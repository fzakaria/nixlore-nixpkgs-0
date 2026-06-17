From: "TheCodedKid" <TheCodedKid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] atopile: 0.12.5 -> 0.15.9
Date: Wed, 17 Jun 2026 22:51:49 +0000
Message-ID: <532805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532805
X-GitHub-Login: TheCodedKid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates atopile 0.12.5 -> 0.15.7. Also adds me (TheCodedKid) as maintainer.

Switch src to fetchPypi: upstream stopped tagging GitHub releases at
  v0.14.3, and hatch-vcs needs the version baked in PKG-INFO.

  - needs Python 3.14; build under python314
  - compiles Zig now: add zig_0_16 + ziglang shim, un-pin scikit-build-core fork
  - init deps atopile-kicad-python (0.5.1) and pyaaf2 (1.7.1)
  - relax more-itertools and atopile-easyeda2kicad (nixpkgs versions lag)
  - doCheck off: 0.15 test suite restructured and needs network/KiCad

Ran nixpkgs-review on x86_64-linux: 5 packages built, 0 failed.
_Note_: atopile now requires Python 3.14, so it moves from python313Packages to python314Packages.

Assisted-by: Claude Code (Claude Opus 4.8)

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532805
base-commit: c7664848e5d510104cda4b6b64c9f5c1cbef4e56
