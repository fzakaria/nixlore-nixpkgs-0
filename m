From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pythran: 0.18.1 -> 0.19.0
Date: Wed, 30 Sep 2026 21:57:49 +0000
Message-ID: <568795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568795
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package update to the latest release:
https://github.com/serge-sans-paille/pythran/blob/0.19.0/Changelog

Highlights: compatibility with newer numpy versions, CPython 3.15 support,
updated pocketfft and xsimd requirements, C++ dependency bumped to C++17,
improved compatibility with 32-bit architectures.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. *(none exist for this package)*
  - [ ] [Package tests] at `passthru.tests`. *(none defined; upstream test
suite has a circular dependency on scipy, so `doCheck = false`)*
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core"
functionality.
- [ ] Ran `nixpkgs-review` on this PR. *(not run: 3,713 rebuilds — see
labels)*
- [x] Tested basic functionality of all binary files, usually in
`./result/bin/`. *(`pythran` and `pythran-config`: compiled a `saxpy` kernel
with the CLI and verified the compiled module computes correctly with numpy)*
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. *(minor version
bump, no breaking changes in Nixpkgs package interface)*
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and
other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568795
base-commit: 80d8492d82791e625f078157ca69c65e3d9819b7
