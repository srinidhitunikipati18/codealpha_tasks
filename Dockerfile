FROM node:20-alpine

WORKDIR /app

# Install root, production server, and client dependencies
COPY package*.json ./
COPY server/package*.json ./server/
COPY client/package*.json ./client/

RUN npm install --omit=dev && \
    npm --prefix server install --omit=dev && \
    npm --prefix client install

# Copy source and build React SPA
COPY . .
RUN npm run build

ENV NODE_ENV=production
ENV PORT=5000

EXPOSE 5000

CMD ["npm", "start"]
