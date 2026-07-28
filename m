From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zennotes-desktop: 2.14.0 -> 2.19.0
Date: Tue, 28 Jul 2026 21:02:16 +0000
Message-ID: <546829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546829
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

zennotes-desktop: 2.14.0 -> 2.19.0

Updates the package to the latest upstream release. The app was tested
manually and launches/works correctly.
Changelog: https://github.com/ZenNotes/zennotes/releases/tag/v2.19.0
(cumulative since 2.14.0: v2.15.0 through v2.19.0)
Also adds myself (@ShowhyT) as a maintainer of this package.

Tested on NixOS-WSL (x86_64-linux).

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546829
base-commit: 109963f4a91ade842ab240e1fa8cf911fcac2e0d
