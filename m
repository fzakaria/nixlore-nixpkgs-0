From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.2.5 -> 1.2.6
Date: Thu, 23 Jul 2026 12:40:52 +0000
Message-ID: <544754.c5058491288@nixpkgs.nixlore.dev>
In-Reply-To: <544754@nixpkgs.nixlore.dev>
References: <544754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544754#issuecomment-5058491288
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a head review I ran against master.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 9 packages marked as broken and skipped:

- haskellPackages.hocker
- haskellPackages.jenkinsPlugins2nix
- haskellPackages.literal-flake-input
- haskellPackages.nix-cache-server
- haskellPackages.nix-freeze-tree
- haskellPackages.nix-tools
- haskellPackages.nixfromnpm
- haskellPackages.servant-nix
- haskellPackages.yarn2nix

  :fast_forward: 3 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 2 packages failed to build:

- graphest
- rcp

  :white_check_mark: 207 packages built:

- appvm
- attic-client
- bundix
- busybox-sandbox-shell
- cached-nix-shell
- cachix
- colmena
- comma
- common-updater-scripts
- crate2nix
- devenv
- dhall-nix
- dhall-nixpkgs
- disko
- dub-to-nix
- dydisnix
- fusioninventory-agent
- gclient2nix
- getoptions
- glpi-agent
- gns3-server
- graalvmPackages.graalvm-ce-musl
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.cli-nix
- haskellPackages.dhall-nix
- haskellPackages.dhall-nixpkgs
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hnix
- haskellPackages.language-nix-unstable
- haskellPackages.nix-paths
- haskellPackages.nix-serve-ng
- haskellPackages.nix-thunk
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- hci
- hercules-ci-agent
- home-manager
- hydra
- jetbrains.clion
- jetbrains.idea
- jetbrains.phpstorm
- jetbrains.pycharm
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.webstorm
- libnixxml
- lix
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.nil
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-du
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nix-update
- lixPackageSets.git.nixos-anywhere
- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nurl
- lixPackageSets.latest.colmena
- lixPackageSets.latest.nil
- lixPackageSets.latest.nix-direnv
- lixPackageSets.latest.nix-du
- lixPackageSets.latest.nix-eval-jobs
- lixPackageSets.latest.nix-fast-build
- lixPackageSets.latest.nix-init
- lixPackageSets.latest.nix-serve-ng
- lixPackageSets.latest.nix-update
- lixPackageSets.latest.nixos-anywhere
- lixPackageSets.latest.nixos-rebuild-ng
- lixPackageSets.latest.nixpkgs-review
- lixPackageSets.latest.nixpkgs-reviewFull
- lixPackageSets.latest.nurl
- lixPackageSets.lix_2_94.colmena
- lixPackageSets.lix_2_94.lix
- lixPackageSets.lix_2_94.nil
- lixPackageSets.lix_2_94.nix-direnv
- lixPackageSets.lix_2_94.nix-du
- lixPackageSets.lix_2_94.nix-eval-jobs
- lixPackageSets.lix_2_94.nix-fast-build
- lixPackageSets.lix_2_94.nix-init
- lixPackageSets.lix_2_94.nix-serve-ng
- lixPackageSets.lix_2_94.nix-update
- lixPackageSets.lix_2_94.nixos-anywhere
- lixPackageSets.lix_2_94.nixos-rebuild-ng
- lixPackageSets.lix_2_94.nixpkgs-review
- lixPackageSets.lix_2_94.nixpkgs-reviewFull
- lixPackageSets.lix_2_94.nurl
- lixStatic
- lua51Packages.luarocks-nix
- lua52Packages.luarocks-nix
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- lua55Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- lux-cli
- musl
- niks3
- nil
- nim_lk
- nix (nixVersions.nix_2_34)
- nix-binary-cache
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-fast-build
- nix-forecast
- nix-heuristic-gc
- nix-index
- nix-init
- nix-inspect
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github
- nix-required-mounts
- nix-scheduler-hook
- nix-serve
- nix-serve-ng
- nix-template
- nix-unit
- nix-update
- nix-user-chroot
- nix-visualize
- nix-web
- nixStatic
- nixVersions.git
- nixVersions.latest
- nixVersions.nix_2_31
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
- nixseparatedebuginfod2
- nixt
- nixtract
- nnd
- npins
- nps
- nuget-to-json
- nurl
- nvfetcher
- omnix
- positron-bin
- publii
- python313Packages.cypari
- python313Packages.nix-kernel
- python313Packages.nix-prefetch-github
- python313Packages.nixpkgs-updaters-library
- python313Packages.snappy
- python314Packages.cypari
- python314Packages.nix-kernel
- python314Packages.nix-prefetch-github
- python314Packages.nixpkgs-updaters-library
- python314Packages.snappy
- ragenix
- sbomnix
- scuba
- snappy-topology
- swiftPackages.swiftpm2nix
- system-manager
- terranix
- tests.arrayUtilities.getRunpathEntries.staticElfFileFails
- tests.dhall.generateDhallDirectoryPackage
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.lib-tests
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
- thedesk
- update-nix-fetchgit
- update-python-libraries
- vimPlugins.cmp-nixpkgs-maintainers
- vimPluginsUpdater
- vulnix
- wp4nix
- wrangler
- zon2nix
