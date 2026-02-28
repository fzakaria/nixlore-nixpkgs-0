From: "hoptodesk" <hoptodesk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hoptodesk: init at 1.46.90
Date: Sat, 28 Feb 2026 09:38:04 +0000
Message-ID: <495142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495142
X-GitHub-Login: hoptodesk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add HopToDesk, a remote desktop application with peer-to-peer connections.

- **Homepage:** https://www.hoptodesk.com
- **License:** AGPL-3.0
- **Platform:** x86_64-linux
- **Source provenance:** Binary (pre-built .deb)

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Assured that relevant documentation is up to date
- [x] Added to `maintainers/maintainer-list.nix`
- [x] New package in `pkgs/by-name`

## Notes for reviewers

- Package is built from pre-compiled .deb using `autoPatchelfHook`
- Desktop file is generated via `makeDesktopItem` (upstream .desktop had hardcoded FHS paths)
- Systemd service file is installed with patched binary paths

---
GitHub: https://github.com/NixOS/nixpkgs/pull/495142
base-commit: bdf1d74604cc3f4127ad4ff2d2f1339494f4fe1a
