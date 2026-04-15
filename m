From: "MCB-SMART-BOY" <MCB-SMART-BOY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gridix: init at 7.2.0
Date: Wed, 15 Apr 2026 13:16:58 +0000
Message-ID: <510299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510299
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- add Gridix 7.2.0 under pkgs/by-name/gr/gridix
- add maintainer entry for mcbsmartboy
- package the egui/eframe desktop app for Linux

## Testing
- `NIX_BUILD_CORES=1 nix-build --max-jobs 1 --no-out-link -E 'with import <nixpkgs> {}; callPackage ./pkgs/by-name/gr/gridix/package.nix {}'`
- 756 tests passed during the Nix build

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510299
base-commit: 56c9bcece4abe64163567e7ee2815c412b6dc934
