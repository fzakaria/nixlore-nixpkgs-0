From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: 3.7.1 -> 3.8.0
Date: Tue, 29 Sep 2026 12:20:12 +0000
Message-ID: <557386.c5890183923@nixpkgs.nixlore.dev>
In-Reply-To: <557386@nixpkgs.nixlore.dev>
References: <557386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557386#issuecomment-5890183923
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 557386`
Commit: [`78779060c188b9d740342bbd1c73726a483a79b0`](https://github.com/NixOS/nixpkgs/commit/78779060c188b9d740342bbd1c73726a483a79b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78779060c188b9d740342bbd1c73726a483a79b0..pull/557386/head))
Merge: [`7aba3d38e37b35466ef2c0525448c975803bde40`](https://github.com/NixOS/nixpkgs/commit/7aba3d38e37b35466ef2c0525448c975803bde40)

Triggered by @Nivalux (88719017)
Logs: https://github.com/Nivalux/nixpkgs-review-gha/actions/runs/36563630868/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package marked as broken and skipped:

- pulsar
:white_check_mark: 42 packages built:

- bundix
- crate2nix
- dub-to-nix
- git-lfs
- crystal2nix
- git-xet
- github-backup
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.nix-thunk
- cabal2nix
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- github-desktop
- lixPackageSets.git.nix-update
- lixPackageSets.lix_2_94.nix-update
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.latest.nix-update)
- lon
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- luarocks-packages-updater
- npins
- nvfetcher
- prefetch-yarn-deps
- lidarr
- prowlarr
- python314Packages.nixpkgs-updaters-library
- radarr
- nixtamal
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- python313Packages.nixpkgs-updaters-library
- vimPluginsUpdater
- sonarr

---
### `aarch64-linux`
:fast_forward: 1 package marked as broken and skipped:

- pulsar
:white_check_mark: 42 packages built:

- bundix
- crate2nix
- dub-to-nix
- git-lfs
- crystal2nix
- git-xet
- github-backup
- cabal2nix
- haskellPackages.cli-nix
- haskellPackages.nix-thunk
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- git-unroll
- github-desktop
- lidarr
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.git.nix-update
- lon
- nim_lk
- nix-prefetch-git
- lixPackageSets.lix_2_94.nix-update
- nix-update
- nix-update-source
- nix-prefetch-scripts
- luarocks-packages-updater
- npins
- prefetch-yarn-deps
- nvfetcher
- nixtamal
- python314Packages.nixpkgs-updaters-library
- prowlarr
- radarr
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- sonarr
- python313Packages.nixpkgs-updaters-library

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 7 packages failed to build:

- lidarr
- lixPackageSets.git.nix-update
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.lix_2_94.nix-update
- lon
- radarr
- sonarr
:white_check_mark: 34 packages built:

- bundix
- cabal2nix
- crate2nix
- crystal2nix
- dub-to-nix
- git-lfs
- git-unroll
- git-xet
- github-backup
- haskellPackages.cli-nix
- haskellPackages.nix-thunk
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- luarocks-packages-updater
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nixtamal
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
