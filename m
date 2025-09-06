From: "fbettag" <fbettag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] vapor: init at 4.105.0
Date: Sat, 06 Sep 2025 00:33:54 +0000
Message-ID: <440549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440549
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add Vapor, a server-side Swift HTTP web framework at version 4.105.0
- Package provides Vapor framework source code for Swift Package Manager integration
- Includes auto-update script for maintaining latest version
- Compatible with existing Swift 5.8 toolchain in nixpkgs

## Test plan
- [x] Package builds successfully with `nix-build -A vapor`
- [x] Sources are properly installed in `/nix/store/.../share/vapor/`
- [x] Package.swift manifest is available for Swift Package Manager
- [x] Auto-update script is functional
- [x] Follows nixpkgs by-name structure conventions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/440549
base-commit: d1537033b5e932eeb7c89165ead8c0f3b322ff31
