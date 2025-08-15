# Use official Node.js LTS image
FROM node:18

# Set the working directory
WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./

# Install production dependencies
RUN npm install --omit-dev

# Copy the rest of the application code
COPY . .

# Expose the app port
EXPOSE 3000

#command to start the app
CMD ["node", "server.js"]
