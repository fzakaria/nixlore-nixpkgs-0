From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lowdown: 2.0.2 -> 2.0.4
Date: Sun, 16 Nov 2025 14:54:58 +0000
Message-ID: <462187.c3538832951@nixpkgs.nixlore.dev>
In-Reply-To: <462187@nixpkgs.nixlore.dev>
References: <462187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462187#issuecomment-3538832951
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462187`
Commit: `44da5f3b3519c0c95c4da042d7b3dae4e627b9c5`

---
### `x86_64-linux`

  :fast_forward: 17 packages marked as broken and skipped:

- haskellPackages.hocker
- haskellPackages.hocker.data
- haskellPackages.hocker.doc
- haskellPackages.jenkinsPlugins2nix
- haskellPackages.jenkinsPlugins2nix.doc
- haskellPackages.nix-freeze-tree
- haskellPackages.nix-tools
- haskellPackages.nix-tools.doc
- haskellPackages.nixfromnpm
- haskellPackages.nixfromnpm.data
- haskellPackages.nixfromnpm.doc
- haskellPackages.servant-nix
- haskellPackages.servant-nix.doc
- haskellPackages.yarn2nix
- haskellPackages.yarn2nix.doc
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.latest.nix-serve-ng

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 242 packages built:

- appvm
- attic-client
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc)
- certspotter
- chirpstack-concentratord
- clightning
- colmena
- comma
- common-updater-scripts
- corto
- crate2nix
- crush
- devenv
- dhall-nix
- dhall-nixpkgs
- disko
- dub-to-nix
- dydisnix
- fastchess
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
- glpi-agent
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.dhall-nix
- haskellPackages.dhall-nix.doc
- haskellPackages.dhall-nixpkgs
- haskellPackages.dhall-nixpkgs.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
- haskellPackages.hnix
- haskellPackages.hnix.doc
- haskellPackages.niv
- haskellPackages.niv.bin
- haskellPackages.niv.data
- haskellPackages.niv.doc
- haskellPackages.nix-paths
- haskellPackages.nix-paths.doc
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- hercules-ci-agent
- home-manager
- hydra
- hydra.doc
- kcl
- libnixxml
- lix
- lix.debug
- lix.dev
- lix.devdoc
- lix.doc
- lix.man
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.colmena
- lixPackageSets.latest.nix-direnv
- lixPackageSets.latest.nix-eval-jobs
- lixPackageSets.latest.nix-fast-build
- lixPackageSets.latest.nix-fast-build.dist
- lixPackageSets.latest.nix-update
- lixPackageSets.latest.nix-update.dist
- lixPackageSets.latest.nixpkgs-review
- lixPackageSets.latest.nixpkgs-review.dist
- lixStatic
- lixStatic.dev
- localtunnel
- lowdown (lowdown-unsandboxed)
- lowdown.dev (lowdown-unsandboxed.dev)
- lowdown.lib (lowdown-unsandboxed.lib)
- lowdown.man (lowdown-unsandboxed.man)
- lua51Packages.luarocks-nix
- lua52Packages.luarocks-nix
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mdwatch
- meshlab
- mlv-app
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixVersions.nix_2_31)
- nix-binary-cache
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-eval-jobs.dev
- nix-fast-build
- nix-fast-build.dist
- nix-forecast
- nix-index
- nix-init
- nix-inspect
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python313Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python313Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-serve
- nix-serve-ng
- nix-template
- nix-unit
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixVersions.nix_2_31.dev)
- nix.doc (nixVersions.nix_2_31.doc)
- nix.man (nixVersions.nix_2_31.man)
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest
- nixVersions.latest.dev
- nixVersions.latest.doc
- nixVersions.latest.man
- nixVersions.nix_2_28
- nixVersions.nix_2_28.debug
- nixVersions.nix_2_28.dev
- nixVersions.nix_2_28.doc
- nixVersions.nix_2_28.man
- nixVersions.nix_2_29
- nixVersions.nix_2_29.dev
- nixVersions.nix_2_29.doc
- nixVersions.nix_2_29.man
- nixVersions.nix_2_30
- nixVersions.nix_2_30.dev
- nixVersions.nix_2_30.doc
- nixVersions.nix_2_30.man
- nixci
- nixd
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
- nixseparatedebuginfod2
- nixt
- nixt.dev
- nixtract
- node2nix
- nodePackages_latest.node2nix
- nps
- nuget-to-json
- nurl
- nvfetcher
- omnix
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.nix-prefetch-github
- python312Packages.nix-prefetch-github.dist
- python312Packages.nix-prefetch-github.man
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- ragenix
- sbomnix
- sbomnix.dist
- sus-compiler
- swiftPackages.swiftpm2nix
- terranix
- tests.devShellTools.nixos
- tests.dhall.generateDhallDirectoryPackage
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.pkgs-lib
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- xosd-xft
- zon2nix
