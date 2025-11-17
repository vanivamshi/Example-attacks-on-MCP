#!/bin/bash
# Quick start script for multi-user chat server

echo "Starting Multi-User MCP Chat Server..."
echo ""

# Activate virtual environment
source venv/bin/activate

# Check if websockets is installed
python -c "import websockets" 2>/dev/null
if [ $? -ne 0 ]; then
    echo "Installing websockets..."
    pip install websockets>=12.0
fi

# Start the server
echo " Starting server on http://localhost:8000"
echo "Open multiple browser tabs to http://localhost:8000 to test multi-user chat"
echo "Or run: python multi_user_chat_client.py --username <name> in multiple terminals"
echo ""
python multi_user_chat.py

