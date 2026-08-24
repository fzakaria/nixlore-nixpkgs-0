From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: enable structuredAttrs
Date: Mon, 24 Aug 2026 15:03:14 +0000
Message-ID: <552697.c5397123176@nixpkgs.nixlore.dev>
In-Reply-To: <552697@nixpkgs.nixlore.dev>
References: <552697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552697#issuecomment-5397123176
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552697`
Commit: `beee139e397fe1df7d8362bb85a2b7219b7e31b0`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.testers.runCommand.bork

  :white_check_mark: 51 packages built:

- bundix
- cabal2nix
- crate2nix
- crystal2nix
- dub-to-nix
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.nix-thunk
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- lidarr
- lixPackageSets.git.nix-update
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.lix_2_94.nix-update
- lon
- luarocks-packages-updater
- nim_lk
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-darcs
- nix-prefetch-fossil
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-pijul
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update
- nix-update-source
- nixtamal
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library
- radarr
- sonarr
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater

`tests.testers.runCommand.bork` is a pre-existing failure.
