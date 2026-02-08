From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-*: fix binary name
Date: Sun, 08 Feb 2026 14:01:45 +0000
Message-ID: <488336.c3867236863@nixpkgs.nixlore.dev>
In-Reply-To: <488336@nixpkgs.nixlore.dev>
References: <488336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488336#issuecomment-3867236863
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488336`
Commit: `c6a0d8cbfed49f4c28c00eda8544cb2855068c01`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

  :white_check_mark: 68 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- corto
- crate2nix
- crush
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist, lixPackageSets.stable.nix-update.dist)
- lixPackageSets.lix_2_93.nix-update
- lixPackageSets.lix_2_93.nix-update.dist
- localtunnel
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mdwatch
- meshlab
- mlv-app
- nim_lk
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-darcs
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-pijul
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nixtamal
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- python314Packages.pymeshlab
- radarr
- sonarr
- sus-compiler
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- xosd-xft
- yarn2nix

---

Build failure of `python314Packages.nixpkgs-updaters-library` seems unrelated, fails on some python dependency (`python314Packages.inject`).
Also successfully built `graphite.cargoDeps`, so `rustPlatform.fetchCargoVendor` seems fine.
And checked a few `nix-prefetch-*` binary filenames and they changed back to previous ones without version string.
