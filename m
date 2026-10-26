From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-lfs: 3.8.0 -> 3.8.1
Date: Mon, 26 Oct 2026 09:21:59 +0000
Message-ID: <579152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579152
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/git-lfs/git-lfs/releases/tag/v3.8.1

Fixes CVE-2026-69260, CVE-2026-69261, CVE-2026-105802, and CVE-2026-105803.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579152`
Commit: `b5c49274a9fa13185aab596e52ac00423a209a49`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- pulsar

  ✅ 43 packages built:

- bundix
- git-lfs
- crate2nix
- dub-to-nix
- github-backup
- crystal2nix
- git-xet
- haskellPackages.cli-nix
- git-unroll
- github-desktop
- haskellPackages.update-nix-fetchgit
- haskellPackages.nvfetcher
- haskellPackages.nix-thunk
- lixPackageSets.latest.nix-update (lixPackageSets.stable.nix-update, lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.lix_2_96.nix-update
- lon
- lixPackageSets.git.nix-update
- nim_lk
- nix-prefetch-git
- luarocks-packages-updater
- nix-update
- mdbook-graphviz
- nix-prefetch-scripts
- nix-update-source
- nvfetcher
- prefetch-swiftpm-deps (swiftPackages.prefetch-swiftpm-deps)
- prefetch-yarn-deps
- npins
- cabal2nix
- python314Packages.nixpkgs-updaters-library
- nixtamal
- python313Packages.nixpkgs-updaters-library
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- update-nix-fetchgit
- update-python-libraries
- prowlarr
- radarr
- vimPluginsUpdater
- lidarr
- sonarr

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
GitHub: https://github.com/NixOS/nixpkgs/pull/579152
base-commit: 886f47f64208f9f3153198480448e36829201074
