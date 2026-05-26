From: "MBanucu" <MBanucu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] python3Packages.exfat-raw: init at 0.1.2
Date: Tue, 26 May 2026 19:14:10 +0000
Message-ID: <524550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524550
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [exfat-raw](https://github.com/MBanucu/exfat-raw) v0.1.2 — a pure-Python library for raw block-level reading and writing of exFAT filesystem timestamps (birth time/btime, modification time).

## Checklist

- [x] Package builds: `nix build .#python3Packages.exfat-raw`
- [x] 16 sandbox-safe tests pass in `checkPhase`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) guidelines

## Notes

- No runtime dependencies beyond the Python stdlib
- Maintainer: @MBanucu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524550
base-commit: c941bbb954ab629631f1850c7411a18aeca17693
