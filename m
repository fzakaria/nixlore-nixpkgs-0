From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_31: 2.31.2 -> 2.31.3
Date: Thu, 08 Jan 2026 19:24:33 +0000
Message-ID: <478158.c3725336116@nixpkgs.nixlore.dev>
In-Reply-To: <478158@nixpkgs.nixlore.dev>
References: <478158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478158#issuecomment-3725336116
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478158 --additional-package nixVersions.nix_2_31.tests`
Commit: `beb32637eeac2a48dffa119905b6ca550c69df43`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 172 packages built:

- appvm
- bundix
- cabal2nix
- cached-nix-shell
- chirpstack-concentratord
- colmena
- comma
- common-updater-scripts
- corto
- crate2nix
- crush
- dhall-nix
- dhall-nixpkgs
- disko
- dub-to-nix
- dydisnix
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
- glpi-agent
- haskellPackages.cabal2nix-unstable
- haskellPackages.cabal2nix-unstable.bin
- haskellPackages.cabal2nix-unstable.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.dhall-nix
- haskellPackages.dhall-nix.doc
- haskellPackages.dhall-nixpkgs
- haskellPackages.dhall-nixpkgs.doc
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.distribution-nixpkgs-unstable.data
- haskellPackages.distribution-nixpkgs-unstable.doc
- haskellPackages.hnix
- haskellPackages.hnix.doc
- haskellPackages.language-nix-unstable
- haskellPackages.language-nix-unstable.doc
- haskellPackages.niv
- haskellPackages.niv.bin
- haskellPackages.niv.data
- haskellPackages.niv.doc
- haskellPackages.nix-paths
- haskellPackages.nix-paths.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- home-manager
- kcl
- libnixxml
- lixPackageSets.git.nix-init
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init)
- lixPackageSets.stable.nix-init (lixPackageSets.lix_2_93.nix-init)
- localtunnel
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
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
- nix (nixVersions.nix_2_31, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-forecast
- nix-index
- nix-init
- nix-pin
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python313Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python313Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-serve
- nix-template
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixVersions.nix_2_31.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_31.doc, nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_31.man, nixVersions.stable.man)
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- nixVersions.nix_2_31.tests.misc
- nixVersions.nix_2_31.tests.nixi686
- nixVersions.nix_2_31.tests.nixi686.dev
- nixVersions.nix_2_31.tests.nixi686.doc
- nixVersions.nix_2_31.tests.nixi686.man
- nixVersions.nix_2_31.tests.nixpkgs-lib
- nixVersions.nix_2_31.tests.pkg-config
- nixVersions.nix_2_31.tests.simpleUefiSystemdBoot
- nixVersions.nix_2_31.tests.srcVersion
- nixVersions.nix_2_31.tests.upgrade
- nixci
- nixos-anywhere
- nixos-generators
- nixos-option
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
- nixtract
- node2nix (nodePackages.node2nix)
- nodePackages_latest.node2nix
- nps
- nuget-to-json
- nurl
- nvfetcher
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- python314Packages.nix-kernel
- python314Packages.nix-kernel.dist
- python314Packages.nix-prefetch-github
- python314Packages.nix-prefetch-github.dist
- python314Packages.nix-prefetch-github.man
- python314Packages.pymeshlab
- ragenix
- sbomnix
- sbomnix.dist
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.devShellTools.nixos
- tests.dhall.generateDhallDirectoryPackage
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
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
