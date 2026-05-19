#!/bin/bash

# SpendRail Worker App - Firebase Hosting Deployment Script
# Deploys to: https://spendrail-worker.web.app
#
# Usage:
#   ./deploy-web.sh         - Build and deploy to Firebase
#   ./deploy-web.sh run     - Run locally with CORS disabled (dev mode)

set -e  # Exit on any error

PROJECT_ID="spendrail"
SITE_NAME="spendrail-worker"
WEB_PORT="4449"

# Local development mode
if [ "$1" = "run" ]; then
    echo "🔧 Running in local development mode..."
    echo "   Port: $WEB_PORT"
    echo "   CORS: disabled"
    echo ""
    flutter run -d web-server --web-port="$WEB_PORT" \
        --web-browser-flag=--disable-web-security \
        --web-browser-flag=--user-data-dir=/tmp/flutter-chrome-dev
    exit 0
fi

echo "🚀 SpendRail Worker App Deployment"
echo "=================================="
echo ""

# Step 1: Clean previous build
echo "🧹 Cleaning previous build..."
flutter clean

# Step 2: Get dependencies
echo "📦 Getting dependencies..."
flutter pub get

# Step 3: Build web release
echo "🔨 Building Flutter web release..."
flutter build web --release

# Step 4: Deploy to Firebase Hosting
echo "☁️  Deploying to Firebase Hosting..."
firebase deploy --only hosting --project "$PROJECT_ID"

echo ""
echo "✅ Deployment complete!"
echo "🌐 Site URL: https://${SITE_NAME}.web.app"
echo ""

