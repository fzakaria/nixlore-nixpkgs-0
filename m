From: "MCB-SMART-BOY" <MCB-SMART-BOY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neve: init at 2.0.0
Date: Tue, 14 Apr 2026 19:39:01 +0000
Message-ID: <510066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510066
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- add `neve` under `pkgs/by-name/ne/neve`
- package the Neve CLI with `rustPlatform.buildRustPackage`
- use system `libgit2`, `libssh2`, `openssl`, `zlib`, and `xz` instead of vendored copies

## Testing
- `nix --extra-experimental-features 'nix-command flakes' build /tmp/nixpkgs#neve --no-link`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510066
base-commit: 29eb4f37a1416ed3906d216aaf145dc24de9c0b1
