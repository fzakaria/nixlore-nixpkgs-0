From: "jackbhickey" <jackbhickey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bento: 1.14.1 -> 1.15.0
Date: Fri, 20 Feb 2026 15:38:59 +0000
Message-ID: <492501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492501
X-GitHub-Login: jackbhickey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  https://github.com/warpstreamlabs/bento/releases/tag/v1.15.0

  ## Things done

  - Built on platform:
    - [x] x86_64-linux
    - [x] aarch64-linux (cross-compiled via `pkgsCross.aarch64-multiplatform`)
    - [ ] x86_64-darwin
    - [x] aarch64-darwin
  - Tested, as applicable:
    - [ ] [NixOS tests] in [nixos/tests].
    - [ ] [Package tests] at `passthru.tests`.
    - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
    - `versionCheckHook` passes (built-in to package)
  - Nixpkgs Release Notes
    - [ ] Package update: when the change is major or breaking.
  - [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

  Commit message:

  bento: 1.14.1 -> 1.15.0

  https://github.com/warpstreamlabs/bento/releases/tag/v1.15.0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492501
base-commit: d95e787199fc8d554163eef5484d3dc68d681c2b
