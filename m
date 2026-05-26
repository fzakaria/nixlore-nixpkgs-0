From: "crmne" <crmne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hyprmoncfg: init at 1.7.0
Date: Tue, 26 May 2026 14:59:49 +0000
Message-ID: <524473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524473
X-GitHub-Login: crmne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Adds hyprmoncfg, a terminal-first monitor configurator and auto-switching daemon for Hyprland.

- Built on platform(s): x86_64-linux
- Tested with: `nix --extra-experimental-features "nix-command flakes" build --impure --expr "let pkgs = import (builtins.getFlake \"nixpkgs\") { system = builtins.currentSystem; }; in pkgs.callPackage ./pkgs/by-name/hy/hyprmoncfg/package.nix {}"` inside `nixos/nix:latest`
- Also checked: `nix-instantiate --parse pkgs/by-name/hy/hyprmoncfg/package.nix`

New package; no NixOS module changes.

https://hyprmoncfg.dev/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524473
base-commit: 1c56877f68d667abae8b8a0637c721c2c1360f6e
