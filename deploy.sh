#!/bin/bash

SERVER_USER="Amazon-Linux"
SERVER_IP="3.26.168.41"

SITE_DIR="./site/"
REMOTE_DIR="/var/www/static-site"

echo "Deploying site..."

rsync -avz \
--delete \
$SITE_DIR \
${SERVER_USER}@${SERVER_IP}:${REMOTE_DIR}

echo "Deployment complete!"
