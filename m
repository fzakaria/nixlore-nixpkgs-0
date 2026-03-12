From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] container: 0.9.0 -> 0.10.0
Date: Thu, 12 Mar 2026 18:30:28 +0000
Message-ID: <499337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499337
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

  Update [apple/container](https://github.com/apple/container) from 0.9.0 to 0.10.0.

  Fix URL template: starting with 0.10.0, Apple changed the release asset naming
  from `container-installer-signed.pkg` to
  `container-${version}-installer-signed.pkg`. The old unversioned URL 404s for
  0.10.0+.

  [Changelog](https://github.com/apple/container/releases/tag/0.10.0)

  ## Things done

  - Built on platform:
    - [x] aarch64-darwin
  - Tested, as applicable:
    - [ ] NixOS tests in `nixos/tests`
    - [x] Package tests at `passthru.tests`
    - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality
  - [ ] Ran `nixpkgs-review` on this PR
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`
  - Nixpkgs Release Notes
    - [ ] Package update: when the change is major or breaking
  - NixOS Release Notes
    - [ ] Module addition: when adding a new NixOS module
    - [ ] Module update: when the change is significant
  - [x] Fits
  [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md),
  `pkgs/README.md`, `maintainers/README.md` and other READMEs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499337
base-commit: 482fd161614d3cdbcd82169ae9102b8b2fc36cc1
