From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.git: 2.35pre20260504 -> 2.35pre20260618
Date: Fri, 19 Jun 2026 12:03:28 +0000
Message-ID: <532575.c4751357994@nixpkgs.nixlore.dev>
In-Reply-To: <532575@nixpkgs.nixlore.dev>
References: <532575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532575#issuecomment-4751357994
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 532575`
Commit: [`40b1d13a21291c43543a0c66f7c285396a5fa5ac`](https://github.com/NixOS/nixpkgs/commit/40b1d13a21291c43543a0c66f7c285396a5fa5ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40b1d13a21291c43543a0c66f7c285396a5fa5ac..pull/532575/head))
Merge: [`9a51e81c0dccefc75f3626a328b7add3ae30e78d`](https://github.com/NixOS/nixpkgs/commit/9a51e81c0dccefc75f3626a328b7add3ae30e78d)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/27815568582/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nixVersions.git

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nixVersions.git

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nixVersions.git

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 4 packages failed to build:

- libnixxml
- nixStatic
- nixtract
- system-manager

  :white_check_mark: 118 packages built:

- appvm
- attic-client
- bundix
- cached-nix-shell
- colmena
- comma
- common-updater-scripts
- crate2nix
- darwin.linux-builder
- darwin.linux-builder-x86_64
- devenv
- dhall-nix
- dhall-nixpkgs
- disko
- dub-to-nix
- dydisnix
- gclient2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.dhall-nix
- haskellPackages.dhall-nixpkgs
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.hnix
- haskellPackages.language-nix-unstable
- haskellPackages.nix-paths
- nix-serve-ng (haskellPackages.nix-serve-ng)
- haskellPackages.nix-thunk
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- home-manager
- lixPackageSets.git.nix-update
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull)
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- lua55Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- lux-cli
- niks3
- nil
- nim_lk
- nix (nixVersions.latest, nixVersions.nix_2_34, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-fast-build
- nix-forecast
- nix-index
- nix-init
- nix-inspect
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-required-mounts
- nix-template
- nix-unit
- nix-update
- nix-visualize
- nix-web
- nixVersions.git
- nixVersions.nix_2_28
- nixVersions.nix_2_30
- nixci
- nixd
- nixf
- nixf-diagnose
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild-ng
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-reviewFull
- nixt
- npins
- nps
- nuget-to-json
- nurl
- nvfetcher
- python313Packages.nix-kernel
- python313Packages.nixpkgs-updaters-library
- python314Packages.nix-kernel
- python314Packages.nix-prefetch-github
- python314Packages.nixpkgs-updaters-library
- ragenix
- sbomnix
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.dhall.generateDhallDirectoryPackage
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.lib-tests
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vulnix
- wp4nix
- zon2nix
