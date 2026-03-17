From: "huanghunr" <huanghunr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] blutter: init at 0-unstable-2026-03-17
Date: Tue, 17 Mar 2026 11:11:06 +0000
Message-ID: <500699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500699
X-GitHub-Login: huanghunr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a new package: `blutter` (https://github.com/worawit/blutter), a Flutter reverse engineering tool.

The package installs a `blutter` wrapper around upstream `blutter.py` and exports the toolchain/runtime environment needed on Nix (cmake/ninja/gcc/pkg-config, ICU and capstone include/library paths).

Because upstream writes build artifacts and fetched Dart SDK sources at runtime, the wrapper runs from a writable state directory under `~/.local/state/blutter/<version>`.

Also adds `huanghunr` to `maintainers/maintainer-list.nix` (in a separate commit).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500699
base-commit: 3a6c66a037925fa06215ce0439d03a63c460890a
