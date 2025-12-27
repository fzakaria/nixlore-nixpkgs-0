From: "stubbedev" <stubbedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] srv: init at 0.1.0
Date: Sat, 27 Dec 2025 11:09:38 +0000
Message-ID: <474540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474540
X-GitHub-Login: stubbedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `srv`, a CLI tool for managing sites with Traefik reverse proxy.

### Features
- Supports both production domains (automatic Let's Encrypt SSL) and local development (trusted *.test domains via mkcert)
- Docker-based deployment with Traefik reverse proxy
- Local DNS server integration for development domains
- Static site hosting with nginx
- Docker Compose site management

### Package Details
- **Homepage:** https://github.com/stubbedev/srv
- **License:** MIT
- **Platforms:** Unix-like systems

### Testing
Built successfully with `nix-build -A srv` on x86_64-linux.

### Checklist
- [x] Builds successfully
- [x] Tests pass (go tests included in build)
- [x] Package placed in correct location (`pkgs/by-name/sr/srv/`)
- [x] Proper meta attributes set
- [x] Used fetchFromGitHub with tagged release
- [x] vendorHash verified

---
GitHub: https://github.com/NixOS/nixpkgs/pull/474540
base-commit: e9059f71f7a9efe7b3d447a997c049e1befa4824
