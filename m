From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] insomnia: 11.6.0 -> 12.2.0
Date: Wed, 14 Jan 2026 19:09:27 +0000
Message-ID: <480124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480124
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation

Version bump for Insomnia from 11.6.0 to 12.2.0

##### Changelog

**Release notes:** https://github.com/Kong/insomnia/releases/tag/core@12.2.0

- Force the dropdown to be positioned below the input, adjust styles
- Fix style issue  
- Fix: revert structuredClone method used for clone in context menu
- Add fuzzy match for searching repos and branches

##### Checklist

- [x] Built on platform(s): x86_64-linux
- ~~[ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)~~ - N/A (no tests exist for insomnia)
- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Built on sandboxed environment
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

##### Notes

- Updated hashes for all platforms (x86_64-linux, x86_64-darwin, aarch64-darwin)
- Package builds successfully and binary executes
- Application reports correct version: 12.2.0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480124
base-commit: c88b7058bbe09dc88150441cc5af0fca27c2065a
