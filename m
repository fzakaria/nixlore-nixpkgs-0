From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nix-prefetch-git: disable maintenance mode via environment variables
Date: Fri, 12 Jun 2026 21:58:16 +0000
Message-ID: <531122.c4695763658@nixpkgs.nixlore.dev>
In-Reply-To: <531122@nixpkgs.nixlore.dev>
References: <531122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531122#issuecomment-4695763658
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 531122`
Commit: [`0c646e3ab595902d8e141ebbec4b59bdc2151eee`](https://github.com/NixOS/nixpkgs/commit/0c646e3ab595902d8e141ebbec4b59bdc2151eee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c646e3ab595902d8e141ebbec4b59bdc2151eee..pull/531122/head))
Merge: [`e363c6cafc31bf2f48423e25adb3a8da26c010b9`](https://github.com/NixOS/nixpkgs/commit/e363c6cafc31bf2f48423e25adb3a8da26c010b9)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/27443165001/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 71 packages built:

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
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lon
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
- radarr
- sonarr
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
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
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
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
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater

---
### `aarch64-linux`

  :white_check_mark: 69 packages built:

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
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lon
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
- radarr
- sonarr
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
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
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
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
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- lidarr
- radarr
- sonarr
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4

  :white_check_mark: 64 packages built:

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
- lixPackageSets.git.nix-update
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lon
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
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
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
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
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
- tests.pnpm.pnpm-fixup-state-db
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- lidarr
- radarr
- sonarr
- tests.fetchFromGitHub.rootDir
- tests.fetchgit.dumb-http-signed-tag
- tests.pnpm.pnpm_11_v3

  :white_check_mark: 63 packages built:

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
- lixPackageSets.git.nix-update
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lon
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
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.fetchTags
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
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11_v4
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
