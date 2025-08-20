From: "teohz" <teohz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cctv-viewer: 0.1.9-unstable-2025-06-13 -> 0.1.9-dev
Date: Wed, 20 Aug 2025 13:32:40 +0000
Message-ID: <435266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435266
X-GitHub-Login: teohz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the `cctv-viewer` package to use a newly created upstream tag (`0.1.9-dev`) instead of a raw commit hash.

This provides a more stable and permanent reference for the package source, following a recommendation from the initial package review.
The description has been updated to be more descriptive and mirror the official one.
The underlying source code is the same.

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
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/435266
base-commit: 7e400f445b05e1183aaf02bc1846995d94313ef1
