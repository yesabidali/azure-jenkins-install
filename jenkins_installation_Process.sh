#!/bin/bash

set -e

JAVA_PACKAGE="openjdk-21-jdk"

JENKINS_KEY_URL="https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key"
JENKINS_KEY_PATH="/usr/share/keyrings/jenkins-keyring.asc"
JENKINS_REPO_FILE="/etc/apt/sources.list.d/jenkins.list"


echo "Updating system..."
sudo apt update -y
sudo apt upgrade -y

echo "Installing Java (${JAVA_PACKAGE})..."
sudo apt install -y "${JAVA_PACKAGE}"

echo "Adding Jenkins repository key..."
curl -fsSL "${JENKINS_KEY_URL}" | sudo tee "${JENKINS_KEY_PATH}" > /dev/null

echo "Adding Jenkins repository..."
echo "deb [signed-by=${JENKINS_KEY_PATH}] https://pkg.jenkins.io/debian-stable binary/" \
  | sudo tee "${JENKINS_REPO_FILE}" > /dev/null

sudo apt update -y

echo "Installing Jenkins..."
sudo apt install -y jenkins

echo "Starting Jenkins..."
sudo systemctl start jenkins
sudo systemctl enable jenkins

echo "Jenkins installed successfully!"
echo "Initial admin password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword


