From: "space-shell" <space-shell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oxicloud: init at 0.5.3
Date: Sat, 04 Apr 2026 19:36:58 +0000
Message-ID: <506724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506724
X-GitHub-Login: space-shell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description

Adding `oxicloud` — a fast and lightweight self-hosted cloud storage alternative to Nextcloud, written in Rust.

- Homepage: https://github.com/DioCrafts/OxiCloud
- License: MIT
- Packaged using `rustPlatform.buildRustPackage`
- Placed in `pkgs/by-name/ox/oxicloud/package.nix` per the by-name convention
- Includes `passthru.updateScript` via `nix-update-script`
- Restricted to `lib.platforms.linux` (upstream only targets Linux)

# Checklist

- [x] package built on `x86_64-linux` via `nix-build -A oxicloud`
- [x] code formatted with `nix fmt`
- [ ] maintainer added (no nixpkgs handle yet)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506724
base-commit: 43dddf9456cc16b1294e63874a45db006c2d2d48
