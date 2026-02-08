From: "LPbigFish" <LPbigFish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ta-lib: 0.4.0 -> 0.6.4, python3Packages.ta-lib: init at 0.6.8
Date: Sun, 08 Feb 2026 18:23:14 +0000
Message-ID: <488412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488412
X-GitHub-Login: LPbigFish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### TA-Lib update 0.4.0 -> 0.6.4
- Updated version to 0.6.4.
- Switched source to the official active repository (https://github.com/TA-lib/ta-lib).
- Added myself as the maintainer.
### python3Packages.ta-lib: init at 0.6.8
- Added derivation for `ta-lib-python` at version 0.6.8.
- Package depends on the updated `ta-lib` library.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/488412
base-commit: c75f3f68807ff199e95b858fad3f04778cbd5f1f
