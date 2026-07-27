From: "KiryuuLight" <KiryuuLight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lazyrsync: init at 0.1.1
Date: Mon, 27 Jul 2026 20:40:41 +0000
Message-ID: <546429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546429
X-GitHub-Login: KiryuuLight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Terminal UI for rsync: reusable transfer profiles, a dry-run diff before transferring, live progress. Shells out to the system `rsync`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable: upstream's test suite runs in `checkPhase` (49 passing), plus `versionCheckHook`.
- [ ] Tested compilation of all packages that depend on this change — new package, no reverse dependencies.
- [x] Tested basic functionality: `lazyrsync --version` → `lazyrsync 0.1.1`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546429
base-commit: ad2bfe731c7afe0acce51a310092357ab9c3e845
