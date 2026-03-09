# # Stage 1: Build the application
# FROM node:23-alpine AS build

# WORKDIR /app

# # Copy package.json and pnpm-lock.yaml to the working directory
# COPY package.json package-lock.json ./

# # Install dependencies
# RUN npm install -g pnpm && pnpm install

# # Copy the rest of the application code
# COPY . .

# # Build the project
# RUN pnpm run build

# # Stage 2: Run the application
# FROM node:23-alpine

# WORKDIR /app

# # Copy only the necessary files from the build stage
# COPY --from=build /app/.output /app/.output

# # Expose port 3000
# EXPOSE 3000

# # Start the application
# CMD ["node", ".output/server/index.mjs"]
FROM nginx:alpine

COPY html/ /usr/share/nginx/html

EXPOSE 80