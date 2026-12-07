From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.11] fetchgit: fix deep cloning from tag reference when not leaving `.git`
Date: Mon, 07 Dec 2026 01:54:05 +0000
Message-ID: <598390.c7469304577@nixpkgs.nixlore.dev>
In-Reply-To: <598390@nixpkgs.nixlore.dev>
References: <598390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598390#issuecomment-7469304577
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 598390`
Commit: [`1f861f5e504be3920e8679e7758fcd2788816dda`](https://github.com/NixOS/nixpkgs/commit/1f861f5e504be3920e8679e7758fcd2788816dda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f861f5e504be3920e8679e7758fcd2788816dda..pull/598390/head))
Merge: [`42d4d8ada641e628520ca626658c3cdebba09425`](https://github.com/NixOS/nixpkgs/commit/42d4d8ada641e628520ca626658c3cdebba09425)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/47728692083/attempts/1

---
### `x86_64-linux`
:white_check_mark: 90 packages built:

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
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.lix_2_96.nix-update
- lon
- luarocks-packages-updater
- mdbook-graphviz
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nixtamal
- npins
- nvfetcher
- prefetch-swiftpm-deps (swiftPackages.prefetch-swiftpm-deps)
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
- tests.fetchFromGitHub.overrideAttrs-owner-fetchgit
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.deep-describe-tag
- tests.fetchgit.describe-tag
- tests.fetchgit.describe-tag-and-parent-rev
- tests.fetchgit.describe-tag-from-rev
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.parent-rev
- tests.fetchgit.parent-rev-nogit
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-deep
- tests.fetchgit.simple-deep-nogit
- tests.fetchgit.simple-deep-tag
- tests.fetchgit.simple-deep-tag-nogit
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
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater

---
### `aarch64-linux`
:white_check_mark: 90 packages built:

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
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.lix_2_96.nix-update
- lon
- luarocks-packages-updater
- mdbook-graphviz
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nixtamal
- npins
- nvfetcher
- prefetch-swiftpm-deps (swiftPackages.prefetch-swiftpm-deps)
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
- tests.fetchFromGitHub.overrideAttrs-owner-fetchgit
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.deep-describe-tag
- tests.fetchgit.describe-tag
- tests.fetchgit.describe-tag-and-parent-rev
- tests.fetchgit.describe-tag-from-rev
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.parent-rev
- tests.fetchgit.parent-rev-nogit
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-deep
- tests.fetchgit.simple-deep-nogit
- tests.fetchgit.simple-deep-tag
- tests.fetchgit.simple-deep-tag-nogit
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
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 7 packages failed to build:

- lon
- nixtamal
- radarr
- sonarr
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_12_v4
:white_check_mark: 83 packages built:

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
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.lix_2_96.nix-update
- luarocks-packages-updater
- mdbook-graphviz
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- npins
- nvfetcher
- prefetch-swiftpm-deps (swiftPackages.prefetch-swiftpm-deps)
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.overrideAttrs-owner-fetchgit
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.deep-describe-tag
- tests.fetchgit.describe-tag
- tests.fetchgit.describe-tag-and-parent-rev
- tests.fetchgit.describe-tag-from-rev
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.parent-rev
- tests.fetchgit.parent-rev-nogit
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-deep
- tests.fetchgit.simple-deep-nogit
- tests.fetchgit.simple-deep-tag
- tests.fetchgit.simple-deep-tag-nogit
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
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
