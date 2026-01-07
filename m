From: "willfish" <willfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] variety: 0.8.13 -> 0.9.0-b1
Date: Wed, 07 Jan 2026 12:23:41 +0000
Message-ID: <477721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477721
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates variety from 0.8.13 to 0.9.0-b1 (beta).

This beta release adds support for COSMIC desktop environment, which is needed for users running the new COSMIC DE. Additionally includes support for KDE Active Blur wallpaper plugin, WebP image format, and fixes Python 3.14 compatibility issues.

Release notes: https://github.com/varietywalls/variety/releases/tag/0.9.0-b1

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`?
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - NixOS test(s) (look inside nixos/tests)
  - and/or package tests
  - or, for functions and "core" functionality, tests in lib/tests or pkgs/test
  - made sure NixOS tests are linked to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- 25.05 Release Notes
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477721
base-commit: 7d5ac2d0f8c739cfae8935e705914cf86e929c26
