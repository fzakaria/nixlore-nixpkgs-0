From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Tue, 09 Dec 2025 14:54:24 +0000
Message-ID: <465497.c3632688222@nixpkgs.nixlore.dev>
In-Reply-To: <465497@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#issuecomment-3632688222
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465497`
Commit: `d11afdcf80e99d0f1436aaa6b744347d24802bb3`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- tests.fetchFromGitHub.fetchTags
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags

  :white_check_mark: 88 packages built:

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
- nix-prefetch-git
- nix-prefetch-scripts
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
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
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

tests.fetchFromGitHub.fetchTags
<pre>Writing objects:  85% (661/777)
Writing objects:  86% (669/777)
Writing objects:  87% (676/777)
Writing objects:  88% (684/777)
Writing objects:  89% (692/777)
Writing objects:  90% (700/777)
Writing objects:  91% (708/777)
Writing objects:  92% (715/777)
Writing objects:  93% (723/777)
Writing objects:  94% (731/777)
Writing objects:  95% (739/777)
Writing objects:  96% (746/777)
Writing objects:  97% (754/777)
Writing objects:  98% (762/777)
Writing objects:  99% (770/777)
Writing objects: 100% (777/777)
Writing objects: 100% (777/777), done.
Total 777 (delta 34), reused 741 (delta 0), pack-reused 0 (from 0)
Enumerating objects: 777, done.
Nothing new to pack.</pre>

tests.fetchgit.dumb-http-signed-tag
<pre>exporting https://git.scottworley.com/pub/git/pinch (rev v3.0.14) into /nix/store/w0phz58hhl9gc6mz7fkd2dh3ymr47smi-dumb-http-signed-tag-source-salted-xd18lacqyns0
Initialized empty Git repository in /nix/store/w0phz58hhl9gc6mz7fkd2dh3ymr47smi-dumb-http-signed-tag-source-salted-xd18lacqyns0/.git/
fatal: dumb http transport does not support shallow capabilities
fatal: dumb http transport does not support shallow capabilities
Unable to checkout refs/tags/v3.0.14 from https://git.scottworley.com/pub/git/pinch.</pre>
