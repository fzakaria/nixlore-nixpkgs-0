From: "danberdev" <danberdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hp-unified-linux-driver: add passthru for sane
Date: Mon, 30 Nov 2026 09:26:36 +0000
Message-ID: <595480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595480
X-GitHub-Login: danberdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





## Things done

76e1f33 introduced a new way to build sane config

This adds missing passthru for sane for 4 more backends in the tree. This was omitted in https://github.com/NixOS/nixpkgs/pull/582714.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595480
base-commit: ca754bde9277dab4f3f654a09eea3d45e573f69d
