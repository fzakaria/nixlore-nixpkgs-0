From: "illia-bobyr" <illia-bobyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nomacs: 3.21.1 -> 3.22.0
Date: Sat, 25 Apr 2026 10:12:11 +0000
Message-ID: <513328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513328
X-GitHub-Login: illia-bobyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nomacs/nomacs/compare/3.21.1...3.22.0

Changelog: https://github.com/nomacs/nomacs/releases/tag/3.22.0

`novomesk/nomacs-plugins` was merged into the main `nomacs/nomacs` repository in:
```gitcommit
commit 326ce6257865c710464d818ed6a880a0116058be
Merge: 03997 20101
Author: Scrubs <scrubbbbs@gmail.com>
Date:   Mon Jun 23 19:43:44 2025 -0500

    Add 'ImageLounge/plugins/' from commit '20101da282f13d3184ece873388e1c234a79b5e7'

    git-subtree-dir: ImageLounge/plugins
    git-subtree-mainline: 0399773e3cdce75aca6b591f6ffd71a9362e9d8b
    git-subtree-split: 20101da282f13d3184ece873388e1c234a79b5e7
```
It has been updated to compile with Qt6 and reformatted.  While `novomesk/nomacs-plugins` does not compile with 3.22.0 any more, due to the Qt version update.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - `N/A` [NixOS tests] in [nixos/tests].
  - `N/A` [Package tests] at `passthru.tests`.
  - `N/A` Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - `N/A` Package update: when the change is major or breaking.
- NixOS Release Notes
  - `N/A` Module addition: when adding a new NixOS module.
  - `N/A` Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513328
base-commit: ca494ae9d014d9a54b44bfb0b1d13d0cc2b97b84
