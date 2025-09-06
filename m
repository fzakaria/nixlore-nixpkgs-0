From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] multiviewer-for-f1: 1.43.2 -> 2.1.0, fix build issues
Date: Sat, 06 Sep 2025 17:09:38 +0000
Message-ID: <440712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440712
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the packaging for `multiviewer-for-f1` to support the latest upstream release and reflect significant changes in the application's structure and naming. The most important changes are grouped below:

Version and source update:

* Updated the package to version `2.1.0` and changed the release ID and SHA256 hash to match the new upstream release.

Renaming and installation adjustments:

* Changed installation paths and wrapper script to use `multiviewer` instead of `multiviewer-for-f1`, reflecting the new application name and directory structure. **(without this change the build fail)**
* Updated the main program entry from `multiviewer-for-f1` to `multiviewer` to match the new binary name.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/440712
base-commit: 50ef33d57b38df1d7575be3696b0c382e3af49fa
