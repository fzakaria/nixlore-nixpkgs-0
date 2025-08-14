From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fetch SSH submodules as HTTPS
Date: Thu, 14 Aug 2025 17:06:03 +0000
Message-ID: <433681.c3189211966@nixpkgs.nixlore.dev>
In-Reply-To: <433681@nixpkgs.nixlore.dev>
References: <433681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433681#issuecomment-3189211966
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433681`

Logs: https://github.com/lzcunt/nixpkgs-review-gha/actions/runs/16967780284

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode

  :white_check_mark: 61 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- crate2nix
- crush
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mdwatch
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
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.fetchtorrent.magnet-link-rqbit-unflattened
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

---

Error logs: `x86_64-linux`

tests.fetchgit.dumb-http-signed-tag
<pre> * [new tag]         v3.0.10    -> v3.0.10
 * [new tag]         v3.0.11    -> v3.0.11
 * [new tag]         v3.0.12    -> v3.0.12
 * [new tag]         v3.0.13    -> v3.0.13
 * [new tag]         v3.0.14    -> v3.0.14
 * [new tag]         v3.0.15    -> v3.0.15
 * [new tag]         v3.0.2     -> v3.0.2
 * [new tag]         v3.0.3     -> v3.0.3
 * [new tag]         v3.0.4     -> v3.0.4
 * [new tag]         v3.0.5     -> v3.0.5
 * [new tag]         v3.0.6     -> v3.0.6
 * [new tag]         v3.0.7     -> v3.0.7
 * [new tag]         v3.0.8     -> v3.0.8
 * [new tag]         v3.0.9     -> v3.0.9
 * [new tag]         v3.1.0     -> v3.1.0
 * [new tag]         v3.2.0     -> v3.2.0
 * [new tag]         v3.3.0     -> v3.3.0
 * [new tag]         v3.3.1     -> v3.3.1
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.fetchTags
<pre> * [new tag]             2.3.6       -> 2.3.6
 * [new tag]             2.3.7       -> 2.3.7
 * [new tag]             2.3.8       -> 2.3.8
 * [new tag]             2.3.9       -> 2.3.9
 * [new tag]             2.30.0      -> 2.30.0
 * [new tag]             2.30.1      -> 2.30.1
 * [new tag]             2.30.2      -> 2.30.2
 * [new tag]             2.4         -> 2.4
 * [new tag]             2.4pre-rc1  -> 2.4pre-rc1
 * [new tag]             2.5.0       -> 2.5.0
 * [new tag]             2.5.1       -> 2.5.1
 * [new tag]             2.6.0       -> 2.6.0
 * [new tag]             2.6.1       -> 2.6.1
 * [new tag]             2.7.0       -> 2.7.0
 * [new tag]             2.8.0       -> 2.8.0
 * [new tag]             2.8.1       -> 2.8.1
 * [new tag]             2.9.0       -> 2.9.0
 * [new tag]             2.9.1       -> 2.9.1
 * [new tag]             2.9.2       -> 2.9.2
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.leave-git
<pre>Resolving deltas:  53% (16/30)
Resolving deltas:  56% (17/30)
Resolving deltas:  60% (18/30)
Resolving deltas:  63% (19/30)
Resolving deltas:  66% (20/30)
Resolving deltas:  70% (21/30)
Resolving deltas:  73% (22/30)
Resolving deltas:  76% (23/30)
Resolving deltas:  80% (24/30)
Resolving deltas:  83% (25/30)
Resolving deltas:  86% (26/30)
Resolving deltas:  90% (27/30)
Resolving deltas:  93% (28/30)
Resolving deltas:  96% (29/30)
Resolving deltas: 100% (30/30)
Resolving deltas: 100% (30/30), done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -> FETCH_HEAD
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.rootDir
<pre>Receiving objects: 100% (61/61)
Receiving objects: 100% (61/61), 23.94 KiB | 1.60 MiB/s, done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -> FETCH_HEAD
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)
remote: Counting objects:  66% (2/3)
remote: Counting objects: 100% (3/3)
remote: Counting objects: 100% (3/3), done.
remote: Compressing objects:  33% (1/3)
remote: Compressing objects:  66% (2/3)
remote: Compressing objects: 100% (3/3)
remote: Compressing objects: 100% (3/3), done.
remote: Total 3 (delta 0), reused 1 (delta 0), pack-reused 0 (from 0)
Receiving objects:  33% (1/3)
Receiving objects:  66% (2/3)
Receiving objects: 100% (3/3)
Receiving objects: 100% (3/3), 526 bytes | 131.00 KiB/s, done.
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.simple
<pre>Resolving deltas:  50% (15/30)
Resolving deltas:  53% (16/30)
Resolving deltas:  56% (17/30)
Resolving deltas:  60% (18/30)
Resolving deltas:  63% (19/30)
Resolving deltas:  70% (21/30)
Resolving deltas:  73% (22/30)
Resolving deltas:  76% (23/30)
Resolving deltas:  80% (24/30)
Resolving deltas:  83% (25/30)
Resolving deltas:  86% (26/30)
Resolving deltas:  90% (27/30)
Resolving deltas:  93% (28/30)
Resolving deltas:  96% (29/30)
Resolving deltas: 100% (30/30)
Resolving deltas: 100% (30/30), done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -> FETCH_HEAD
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.sparseCheckout
<pre>Receiving objects:  93% (493/530)
Receiving objects:  94% (499/530)
Receiving objects:  95% (504/530)
Receiving objects:  96% (509/530)
Receiving objects:  97% (515/530)
Receiving objects:  98% (520/530)
Receiving objects:  99% (525/530)
Receiving objects: 100% (530/530)
Receiving objects: 100% (530/530), 617.49 KiB | 8.95 MiB/s, done.
Resolving deltas:   0% (0/7)
Resolving deltas:  14% (1/7)
Resolving deltas:  28% (2/7)
Resolving deltas:  42% (3/7)
Resolving deltas:  57% (4/7)
Resolving deltas:  71% (5/7)
Resolving deltas:  85% (6/7)
Resolving deltas: 100% (7/7)
Resolving deltas: 100% (7/7), done.
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.sparseCheckoutNonConeMode
<pre>Receiving objects:  93% (479/514)
Receiving objects:  94% (484/514)
Receiving objects:  95% (489/514)
Receiving objects:  96% (494/514)
Receiving objects:  97% (499/514)
Receiving objects:  98% (504/514)
Receiving objects:  99% (509/514)
Receiving objects: 100% (514/514)
Receiving objects: 100% (514/514), 595.74 KiB | 8.89 MiB/s, done.
Resolving deltas:   0% (0/7)
Resolving deltas:  14% (1/7)
Resolving deltas:  28% (2/7)
Resolving deltas:  42% (3/7)
Resolving deltas:  57% (4/7)
Resolving deltas:  71% (5/7)
Resolving deltas:  85% (6/7)
Resolving deltas: 100% (7/7)
Resolving deltas: 100% (7/7), done.
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode

  :white_check_mark: 60 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- crate2nix
- crush
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mdwatch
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
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.fetchtorrent.magnet-link-rqbit-unflattened
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

---

Error logs: `aarch64-linux`

tests.fetchgit.dumb-http-signed-tag
<pre> * [new tag]         v3.0.10    -> v3.0.10
 * [new tag]         v3.0.11    -> v3.0.11
 * [new tag]         v3.0.12    -> v3.0.12
 * [new tag]         v3.0.13    -> v3.0.13
 * [new tag]         v3.0.14    -> v3.0.14
 * [new tag]         v3.0.15    -> v3.0.15
 * [new tag]         v3.0.2     -> v3.0.2
 * [new tag]         v3.0.3     -> v3.0.3
 * [new tag]         v3.0.4     -> v3.0.4
 * [new tag]         v3.0.5     -> v3.0.5
 * [new tag]         v3.0.6     -> v3.0.6
 * [new tag]         v3.0.7     -> v3.0.7
 * [new tag]         v3.0.8     -> v3.0.8
 * [new tag]         v3.0.9     -> v3.0.9
 * [new tag]         v3.1.0     -> v3.1.0
 * [new tag]         v3.2.0     -> v3.2.0
 * [new tag]         v3.3.0     -> v3.3.0
 * [new tag]         v3.3.1     -> v3.3.1
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.fetchTags
<pre> * [new tag]             2.3.6       -> 2.3.6
 * [new tag]             2.3.7       -> 2.3.7
 * [new tag]             2.3.8       -> 2.3.8
 * [new tag]             2.3.9       -> 2.3.9
 * [new tag]             2.30.0      -> 2.30.0
 * [new tag]             2.30.1      -> 2.30.1
 * [new tag]             2.30.2      -> 2.30.2
 * [new tag]             2.4         -> 2.4
 * [new tag]             2.4pre-rc1  -> 2.4pre-rc1
 * [new tag]             2.5.0       -> 2.5.0
 * [new tag]             2.5.1       -> 2.5.1
 * [new tag]             2.6.0       -> 2.6.0
 * [new tag]             2.6.1       -> 2.6.1
 * [new tag]             2.7.0       -> 2.7.0
 * [new tag]             2.8.0       -> 2.8.0
 * [new tag]             2.8.1       -> 2.8.1
 * [new tag]             2.9.0       -> 2.9.0
 * [new tag]             2.9.1       -> 2.9.1
 * [new tag]             2.9.2       -> 2.9.2
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.leave-git
<pre>Resolving deltas:  53% (16/30)
Resolving deltas:  56% (17/30)
Resolving deltas:  60% (18/30)
Resolving deltas:  63% (19/30)
Resolving deltas:  66% (20/30)
Resolving deltas:  70% (21/30)
Resolving deltas:  73% (22/30)
Resolving deltas:  76% (23/30)
Resolving deltas:  80% (24/30)
Resolving deltas:  83% (25/30)
Resolving deltas:  86% (26/30)
Resolving deltas:  90% (27/30)
Resolving deltas:  93% (28/30)
Resolving deltas:  96% (29/30)
Resolving deltas: 100% (30/30)
Resolving deltas: 100% (30/30), done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -> FETCH_HEAD
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.rootDir
<pre>Receiving objects: 100% (61/61)
Receiving objects: 100% (61/61), 23.94 KiB | 1.84 MiB/s, done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -> FETCH_HEAD
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)
remote: Counting objects:  66% (2/3)
remote: Counting objects: 100% (3/3)
remote: Counting objects: 100% (3/3), done.
remote: Compressing objects:  33% (1/3)
remote: Compressing objects:  66% (2/3)
remote: Compressing objects: 100% (3/3)
remote: Compressing objects: 100% (3/3), done.
remote: Total 3 (delta 0), reused 1 (delta 0), pack-reused 0 (from 0)
Receiving objects:  33% (1/3)
Receiving objects:  66% (2/3)
Receiving objects: 100% (3/3)
Receiving objects: 100% (3/3), 526 bytes | 526.00 KiB/s, done.
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.sparseCheckout
<pre>Receiving objects:  94% (499/530)
Receiving objects:  95% (504/530)
Receiving objects:  96% (509/530)
Receiving objects:  97% (515/530)
Receiving objects:  98% (520/530)
remote: Total 530 (delta 7), reused 246 (delta 2), pack-reused 0 (from 0)
Receiving objects:  99% (525/530)
Receiving objects: 100% (530/530)
Receiving objects: 100% (530/530), 617.49 KiB | 9.80 MiB/s, done.
Resolving deltas:   0% (0/7)
Resolving deltas:  14% (1/7)
Resolving deltas:  28% (2/7)
Resolving deltas:  42% (3/7)
Resolving deltas:  57% (4/7)
Resolving deltas:  71% (5/7)
Resolving deltas:  85% (6/7)
Resolving deltas: 100% (7/7)
Resolving deltas: 100% (7/7), done.
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.sparseCheckoutNonConeMode
<pre>Receiving objects:  93% (479/514)
Receiving objects:  94% (484/514)
Receiving objects:  95% (489/514)
Receiving objects:  96% (494/514)
Receiving objects:  97% (499/514)
Receiving objects:  98% (504/514)
Receiving objects:  99% (509/514)
Receiving objects: 100% (514/514)
Receiving objects: 100% (514/514), 595.74 KiB | 8.51 MiB/s, done.
Resolving deltas:   0% (0/7)
Resolving deltas:  14% (1/7)
Resolving deltas:  28% (2/7)
Resolving deltas:  42% (3/7)
Resolving deltas:  57% (4/7)
Resolving deltas:  71% (5/7)
Resolving deltas:  85% (6/7)
Resolving deltas: 100% (7/7)
Resolving deltas: 100% (7/7), done.
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 32 packages failed to build:

- crush
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- npins
- prowlarr
- radarr
- sonarr
- sus-compiler
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchurl.header
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

  :white_check_mark: 33 packages built:

- bundix
- cabal2nix
- crate2nix
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mdwatch
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nvfetcher
- prefetch-yarn-deps
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.fetchtorrent.magnet-link-rqbit-unflattened
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference

---

Error logs: `x86_64-darwin`

haskellPackages.nvfetcher
<pre>[ 7 of 16] Compiling NvFetcher.PackageSet
[ 8 of 16] Compiling NvFetcher.Utils
[ 9 of 16] Compiling NvFetcher.Nvchecker
[10 of 16] Compiling NvFetcher.NixExpr
[11 of 16] Compiling NvFetcher.ExtractSrc
[12 of 16] Compiling NvFetcher.FetchRustGitDeps

src/NvFetcher/FetchRustGitDeps.hs:50:18: warning: [GHC-63394] [-Wx-partial]
    In the use of ‘head’
    (imported from Prelude, but defined in GHC.List):
    "This is a partial function, it throws an error on empty lists. Use pattern matching or Data.List.uncons instead. Consider refactoring to use Data.List.NonEmpty."
   |
50 |     cargoLock <- head . HMap.elems <$> extractSrc fetcher lockPath
   |                  ^^^^
[13 of 16] Compiling NvFetcher.Core
[14 of 16] Compiling Paths_nvfetcher
[15 of 16] Compiling NvFetcher.Options
[16 of 16] Compiling NvFetcher
[ 1 of 16] Compiling NvFetcher.Config
[ 2 of 16] Compiling NvFetcher.Types</pre>

npins
<pre>   Compiling clap_derive v4.5.32
   Compiling env_filter v0.1.3
   Compiling hyper-rustls v0.27.5
   Compiling parking_lot v0.12.3
   Compiling url v2.5.4
   Compiling serde_urlencoded v0.7.1
   Compiling http-body-util v0.1.3
   Compiling rustls-pemfile v2.2.0
   Compiling futures-executor v0.3.31
   Compiling base64 v0.22.1
   Compiling mime v0.3.17
   Compiling ipnet v2.11.0
   Compiling futures v0.3.31
   Compiling crossterm v0.28.1
   Compiling reqwest v0.12.15
   Compiling env_logger v0.11.8
   Compiling clap v4.5.36
   Compiling lenient_version v0.4.2
   Compiling async-trait v0.1.88
   Compiling npins v0.3.1 (/nix/build/nix-build-npins-0.3.1.drv-4045-3810863283/source)</pre>

tests.fetchgit.dumb-http-signed-tag
<pre> * [new tag]         v3.0.10    -> v3.0.10
 * [new tag]         v3.0.11    -> v3.0.11
 * [new tag]         v3.0.12    -> v3.0.12
 * [new tag]         v3.0.13    -> v3.0.13
 * [new tag]         v3.0.14    -> v3.0.14
 * [new tag]         v3.0.15    -> v3.0.15
 * [new tag]         v3.0.2     -> v3.0.2
 * [new tag]         v3.0.3     -> v3.0.3
 * [new tag]         v3.0.4     -> v3.0.4
 * [new tag]         v3.0.5     -> v3.0.5
 * [new tag]         v3.0.6     -> v3.0.6
 * [new tag]         v3.0.7     -> v3.0.7
 * [new tag]         v3.0.8     -> v3.0.8
 * [new tag]         v3.0.9     -> v3.0.9
 * [new tag]         v3.1.0     -> v3.1.0
 * [new tag]         v3.2.0     -> v3.2.0
 * [new tag]         v3.3.0     -> v3.3.0
 * [new tag]         v3.3.1     -> v3.3.1
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.fetchTags
<pre> * [new tag]             2.3.6       -> 2.3.6
 * [new tag]             2.3.7       -> 2.3.7
 * [new tag]             2.3.8       -> 2.3.8
 * [new tag]             2.3.9       -> 2.3.9
 * [new tag]             2.30.0      -> 2.30.0
 * [new tag]             2.30.1      -> 2.30.1
 * [new tag]             2.30.2      -> 2.30.2
 * [new tag]             2.4         -> 2.4
 * [new tag]             2.4pre-rc1  -> 2.4pre-rc1
 * [new tag]             2.5.0       -> 2.5.0
 * [new tag]             2.5.1       -> 2.5.1
 * [new tag]             2.6.0       -> 2.6.0
 * [new tag]             2.6.1       -> 2.6.1
 * [new tag]             2.7.0       -> 2.7.0
 * [new tag]             2.8.0       -> 2.8.0
 * [new tag]             2.8.1       -> 2.8.1
 * [new tag]             2.9.0       -> 2.9.0
 * [new tag]             2.9.1       -> 2.9.1
 * [new tag]             2.9.2       -> 2.9.2
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.leave-git
<pre>Resolving deltas:  53% (16/30)
Resolving deltas:  56% (17/30)
Resolving deltas:  60% (18/30)
Resolving deltas:  63% (19/30)
Resolving deltas:  66% (20/30)
Resolving deltas:  70% (21/30)
Resolving deltas:  73% (22/30)
Resolving deltas:  76% (23/30)
Resolving deltas:  80% (24/30)
Resolving deltas:  83% (25/30)
Resolving deltas:  86% (26/30)
Resolving deltas:  90% (27/30)
Resolving deltas:  93% (28/30)
Resolving deltas:  96% (29/30)
Resolving deltas: 100% (30/30)
Resolving deltas: 100% (30/30), done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -> FETCH_HEAD
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.rootDir
<pre>Receiving objects: 100% (61/61)
Receiving objects: 100% (61/61), 23.94 KiB | 2.99 MiB/s, done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -> FETCH_HEAD
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)
remote: Counting objects:  66% (2/3)
remote: Counting objects: 100% (3/3)
remote: Counting objects: 100% (3/3), done.
remote: Compressing objects:  33% (1/3)
remote: Compressing objects:  66% (2/3)
remote: Compressing objects: 100% (3/3)
remote: Compressing objects: 100% (3/3), done.
remote: Total 3 (delta 0), reused 1 (delta 0), pack-reused 0 (from 0)
Receiving objects:  33% (1/3)
Receiving objects:  66% (2/3)
Receiving objects: 100% (3/3)
Receiving objects: 100% (3/3), 526 bytes | 131.00 KiB/s, done.
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.testers.runCommand.bork
<pre>                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don't call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
>               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command '['/nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/bin/python3.13', '-m', 'bork', 'download', 'gh:duckinator/emanate', 'v7.0.0']' returned non-zero exit status 1.

/nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED bork/tests/test_cmd_download.py::test_download - subprocess.CalledProcessError: Command '['/nix/store/9zzyv1p496m8b7j8v3y2dq...
================== 1 failed, 3 passed, 5 deselected in 56.00s ==================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 55 packages failed to build:

- cabal2nix
- crate2nix
- crush
- gcalcli
- gcalcli.dist
- haskellPackages.cabal2nix-unstable
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mdwatch
- nim_lk
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchtorrent.magnet-link-rqbit-unflattened
- tests.fetchurl.header
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

  :white_check_mark: 10 packages built:

- bundix
- crystal2nix
- dub-to-nix
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- nix-prefetch-git
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference

---

Error logs: `aarch64-darwin`

crate2nix
<pre>   Compiling toml_edit v0.22.14
   Compiling globwalk v0.9.1
   Compiling form_urlencoded v1.2.1
   Compiling idna v0.5.0
   Compiling unic-segment v0.9.0
   Compiling pest_derive v2.7.10
   Compiling structopt-derive v0.4.18
   Compiling regex v1.10.5
   Compiling cargo-platform v0.1.8
   Compiling either v1.13.0
   Compiling itertools v0.12.1
   Compiling cargo_metadata v0.18.1
   Compiling tera v1.20.0
   Compiling structopt v0.3.26
   Compiling toml v0.8.14
   Compiling url v2.5.2
   Compiling pathdiff v0.2.1
   Compiling hex v0.4.3
   Compiling nix-base32 v0.1.1
   Compiling crate2nix v0.14.1 (/nix/build/nix-build-crate2nix-0.14.1.drv-4005-2009940899/source/crate2nix)</pre>

lon
<pre>   Compiling ed25519-dalek v2.1.1
   Compiling url v2.5.4
   Compiling bstr v1.12.0
   Compiling lon v0.8.0 (/nix/build/nix-build-lon-0.8.0.drv-4005-2009940903/source/rust/lon)
   Compiling chrono v0.4.40
   Compiling serde_urlencoded v0.7.1
   Compiling http-body-util v0.1.3
   Compiling rustls-pemfile v2.2.0
   Compiling thread_local v1.1.8
   Compiling nom v8.0.0
   Compiling is-terminal v0.4.16
   Compiling termcolor v1.1.3
   Compiling mime v0.3.17
   Compiling base64 v0.22.1
   Compiling ipnet v2.11.0
   Compiling fastrand v2.3.0
   Compiling glob v0.3.2
   Compiling data-encoding v2.9.0
   Compiling tempfile v3.20.0
   Compiling reqwest v0.12.15</pre>

tests.fetchgit.dumb-http-signed-tag
<pre> * [new tag]         v3.0.10    -> v3.0.10
 * [new tag]         v3.0.11    -> v3.0.11
 * [new tag]         v3.0.12    -> v3.0.12
 * [new tag]         v3.0.13    -> v3.0.13
 * [new tag]         v3.0.14    -> v3.0.14
 * [new tag]         v3.0.15    -> v3.0.15
 * [new tag]         v3.0.2     -> v3.0.2
 * [new tag]         v3.0.3     -> v3.0.3
 * [new tag]         v3.0.4     -> v3.0.4
 * [new tag]         v3.0.5     -> v3.0.5
 * [new tag]         v3.0.6     -> v3.0.6
 * [new tag]         v3.0.7     -> v3.0.7
 * [new tag]         v3.0.8     -> v3.0.8
 * [new tag]         v3.0.9     -> v3.0.9
 * [new tag]         v3.1.0     -> v3.1.0
 * [new tag]         v3.2.0     -> v3.2.0
 * [new tag]         v3.3.0     -> v3.3.0
 * [new tag]         v3.3.1     -> v3.3.1
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.fetchTags
<pre> * [new tag]             2.3.6       -> 2.3.6
 * [new tag]             2.3.7       -> 2.3.7
 * [new tag]             2.3.8       -> 2.3.8
 * [new tag]             2.3.9       -> 2.3.9
 * [new tag]             2.30.0      -> 2.30.0
 * [new tag]             2.30.1      -> 2.30.1
 * [new tag]             2.30.2      -> 2.30.2
 * [new tag]             2.4         -> 2.4
 * [new tag]             2.4pre-rc1  -> 2.4pre-rc1
 * [new tag]             2.5.0       -> 2.5.0
 * [new tag]             2.5.1       -> 2.5.1
 * [new tag]             2.6.0       -> 2.6.0
 * [new tag]             2.6.1       -> 2.6.1
 * [new tag]             2.7.0       -> 2.7.0
 * [new tag]             2.8.0       -> 2.8.0
 * [new tag]             2.8.1       -> 2.8.1
 * [new tag]             2.9.0       -> 2.9.0
 * [new tag]             2.9.1       -> 2.9.1
 * [new tag]             2.9.2       -> 2.9.2
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.leave-git
<pre>Resolving deltas:  46% (14/30)
Resolving deltas:  50% (15/30)
Resolving deltas:  56% (17/30)
Resolving deltas:  60% (18/30)
Resolving deltas:  63% (19/30)
Resolving deltas:  66% (20/30)
Resolving deltas:  70% (21/30)
Resolving deltas:  73% (22/30)
Resolving deltas:  76% (23/30)
Resolving deltas:  80% (24/30)
Resolving deltas:  83% (25/30)
Resolving deltas:  90% (27/30)
Resolving deltas:  93% (28/30)
Resolving deltas:  96% (29/30)
Resolving deltas: 100% (30/30)
Resolving deltas: 100% (30/30), done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -> FETCH_HEAD
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.rootDir
<pre>Receiving objects: 100% (61/61)
Receiving objects: 100% (61/61), 23.94 KiB | 23.94 MiB/s, done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -> FETCH_HEAD
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)
remote: Counting objects:  66% (2/3)
remote: Counting objects: 100% (3/3)
remote: Counting objects: 100% (3/3), done.
remote: Compressing objects:  33% (1/3)
remote: Compressing objects:  66% (2/3)
remote: Compressing objects: 100% (3/3)
remote: Compressing objects: 100% (3/3), done.
remote: Total 3 (delta 0), reused 1 (delta 0), pack-reused 0 (from 0)
Receiving objects:  33% (1/3)
Receiving objects:  66% (2/3)
Receiving objects: 100% (3/3)
Receiving objects: 100% (3/3), 526 bytes | 22.00 KiB/s, done.
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.fetchgit.simple
<pre>Resolving deltas:  53% (16/30)
Resolving deltas:  56% (17/30)
Resolving deltas:  60% (18/30)
Resolving deltas:  63% (19/30)
Resolving deltas:  66% (20/30)
Resolving deltas:  70% (21/30)
Resolving deltas:  73% (22/30)
Resolving deltas:  76% (23/30)
Resolving deltas:  80% (24/30)
Resolving deltas:  83% (25/30)
Resolving deltas:  86% (26/30)
Resolving deltas:  90% (27/30)
Resolving deltas:  93% (28/30)
Resolving deltas:  96% (29/30)
Resolving deltas: 100% (30/30)
Resolving deltas: 100% (30/30), done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -> FETCH_HEAD
Switched to a new branch 'fetchgit'
sed: can't read .gitmodules: No such file or directory</pre>

tests.testers.runCommand.bork
<pre>                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don't call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
>               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command '['/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/bin/python3.13', '-m', 'bork', 'download', 'gh:duckinator/emanate', 'v7.0.0']' returned non-zero exit status 1.

/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED bork/tests/test_cmd_download.py::test_download - subprocess.CalledProcessError: Command '['/nix/store/v72ywdz0dd2d6sb3knymx9...
================== 1 failed, 3 passed, 5 deselected in 48.51s ==================</pre>
