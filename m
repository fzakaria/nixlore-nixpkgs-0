From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Wed, 10 Dec 2025 16:49:48 +0000
Message-ID: <462164.c3638033908@nixpkgs.nixlore.dev>
In-Reply-To: <462164@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#issuecomment-3638033908
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462164`
Commit: `d4fa274867a0705e49940e2fc72915575a04518d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path

  :white_check_mark: 65 packages built:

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
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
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
- npins
- nvfetcher
- outline
- prefetch-yarn-deps
- prowlarr
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- xosd-xft
- yarn2nix

---

Error logs: `x86_64-linux`

tests.fetchgit.cached-prefetch-avoids-fetch
<pre>/nix/store/g0q8wlivhr1rrjggfyimycjv83h00wlh-nix-prefetch-git/bin/nix-prefetch-git: /nix/store/py8jvr0ad6hsrzpk8f0m0yzawp18p214-nix-prefetch-git: /usr/bin/env: bad interpreter: No such file or directory</pre>
