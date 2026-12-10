From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mcp-nixos: add jamesbrink as maintainer
Date: Thu, 10 Dec 2026 18:31:04 +0000
Message-ID: <600452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600452
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `@jamesbrink` (upstream author/maintainer of `utensils/mcp-nixos`) as a co-maintainer of `pkgs.mcp-nixos` alongside `@amadejkastelic`.

*(Note: Updating `mcp-nixos` to `3.1.2` requires `fastmcp >= 4.0.0`, so that version bump will follow once #563493 lands.)*

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is sandboxing enabled in `nix.conf`? (N/A — Linux with sandboxing enabled)
- [x] Tested, as applicable:
  - `nixfmt --check pkgs/by-name/mc/mcp-nixos/package.nix`
  - `nix-instantiate --eval --strict -A mcp-nixos.meta.maintainers`
  - `nix-build -A mcp-nixos --no-out-link`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600452
base-commit: bf961ac608e7b6ce349a8f291524bc8ce57ccc63
