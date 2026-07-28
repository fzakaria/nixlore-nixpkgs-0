From: "aaqaishtyaq" <aaqaishtyaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iay: 0.4.3 -> 0.5.0
Date: Tue, 28 Jul 2026 15:10:48 +0000
Message-ID: <546723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546723
X-GitHub-Login: aaqaishtyaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update `iay` from 0.4.3 to 0.5.0.

- Release: https://github.com/aaqaishtyaq/iay/releases/tag/v0.5.0
- Diff: https://github.com/aaqaishtyaq/iay/compare/v0.4.3...v0.5.0

Also add `gitMinimal` to `nativeCheckInputs` so the new VCS regression integration tests can run in the check phase.

## Things done

- Built on macOS (aarch64-darwin): `iay` package builds and all tests pass (including `vcs_regression`)
- Tested using sandboxing (nix sandbox)

- [x] Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] Tested, as applicable:
  - [ ] NixOS test(s)
  - [x] package tests (as defined in package.nix / cargo tests)
- [ ] Tested basic functionality of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546723
base-commit: c26400d70d97cf5e5197dda2f366e86cf51f46b3
