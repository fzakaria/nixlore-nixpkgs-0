From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Sat, 17 Oct 2026 20:33:56 +0000
Message-ID: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# WIP -- do not merge

Need to bundle Chromium in a way that works.


### python3Packages.choreographer: 1.2.0 -> 1.4.1

RELEASE: https://github.com/plotly/choreographer/releases/tag/v1.4.0 (no prior releases listed)
CHANGELOG: https://github.com/plotly/choreographer/blob/main/CHANGELOG.md#140----2026-09-16

1. Version update
2. Added self as maintainer

### python3Packages.kaleido: 0.2.1 -> 1.5.0

RELEASE: https://github.com/plotly/kaleido/releases/tag/v1.5.0
CHANGELOG: https://github.com/plotly/kaleido/blob/main/CHANGELOG.md

1. Build from gitHub instead of pypi
4. The build is sane enough to build via setuptools instead of dowhnloading a wheel
5. Enabled testing
6. Added self as maintainer

### python3Packages.plotly: 6.8.0 -> 7.1.0

DIFF: https://github.com/plotly/plotly.py/compare/v6.8.0...v7.1.0
CHANGELOG: https://github.com/plotly/plotly.py/blob/main/CHANGELOG.md#710---2026-09-15

Closes #569952

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575385
base-commit: 4f3b10098b6d004057167f1784018286fe3414cc
