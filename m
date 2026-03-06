From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mdbook-linkcheck2: init at 0.12.0
Date: Fri, 06 Mar 2026 22:03:24 +0000
Message-ID: <491741.c4014404503@nixpkgs.nixlore.dev>
In-Reply-To: <491741@nixpkgs.nixlore.dev>
References: <491741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491741#issuecomment-4014404503
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491741`
Commit: `2790cfc4dabe5d2bc2a00074fb948a8cc1b2c9fc`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- lua55Packages.luarocks-nix
- node2nix (nodePackages.node2nix)
- nodePackages_latest.node2nix
- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 256 packages built:

- appvm
- attic-client
- bundix
- cached-nix-shell
- cachix (cachix.bin)
- chirpstack-concentratord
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
- fusioninventory-agent
- gcalcli
- gcalcli.dist
- gclient2nix
- glpi-agent
- haskellPackages.cabal2nix-unstable
- haskellPackages.cabal2nix-unstable.bin
- haskellPackages.cabal2nix-unstable.doc
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.dhall-nix
- haskellPackages.dhall-nix.doc
- haskellPackages.dhall-nixpkgs
- haskellPackages.dhall-nixpkgs.doc
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.distribution-nixpkgs-unstable.data
- haskellPackages.distribution-nixpkgs-unstable.doc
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
- haskellPackages.language-nix-unstable
- haskellPackages.language-nix-unstable.doc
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
- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_94.lix, lixPackageSets.stable.lix)
- lix.debug (lixPackageSets.latest.lix.debug, lixPackageSets.lix_2_94.lix.debug, lixPackageSets.stable.lix.debug)
- lix.dev (lixPackageSets.latest.lix.dev, lixPackageSets.lix_2_94.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.latest.lix.devdoc, lixPackageSets.lix_2_94.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.latest.lix.doc, lixPackageSets.lix_2_94.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.latest.lix.man, lixPackageSets.lix_2_94.lix.man, lixPackageSets.stable.lix.man)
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
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.git.nurl
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_94.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_94.nix-direnv, lixPackageSets.stable.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs, lixPackageSets.stable.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist, lixPackageSets.stable.nix-fast-build.dist)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist, lixPackageSets.stable.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist, lixPackageSets.stable.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull, lixPackageSets.stable.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist, lixPackageSets.stable.nixpkgs-reviewFull.dist)
- lixPackageSets.latest.nurl (lixPackageSets.lix_2_94.nurl, lixPackageSets.stable.nurl)
- lixPackageSets.lix_2_93.colmena
- lixPackageSets.lix_2_93.lix
- lixPackageSets.lix_2_93.lix.debug
- lixPackageSets.lix_2_93.lix.dev
- lixPackageSets.lix_2_93.lix.devdoc
- lixPackageSets.lix_2_93.lix.doc
- lixPackageSets.lix_2_93.lix.man
- lixPackageSets.lix_2_93.nix-direnv
- lixPackageSets.lix_2_93.nix-eval-jobs
- lixPackageSets.lix_2_93.nix-fast-build
- lixPackageSets.lix_2_93.nix-fast-build.dist
- lixPackageSets.lix_2_93.nix-init
- lixPackageSets.lix_2_93.nix-update
- lixPackageSets.lix_2_93.nix-update.dist
- lixPackageSets.lix_2_93.nixpkgs-review
- lixPackageSets.lix_2_93.nixpkgs-review.dist
- lixPackageSets.lix_2_93.nixpkgs-reviewFull
- lixPackageSets.lix_2_93.nixpkgs-reviewFull.dist
- lixPackageSets.lix_2_93.nurl
- localtunnel
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mdbook-linkcheck2
- mdwatch
- meshlab
- mlv-app
- niks3
- nil
- nim_lk
- nix (nixVersions.nix_2_31, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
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
- nix-serve-ng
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
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest (nixVersions.nix_2_33)
- nixVersions.latest.dev (nixVersions.nix_2_33.dev)
- nixVersions.latest.doc (nixVersions.nix_2_33.doc)
- nixVersions.latest.man (nixVersions.nix_2_33.man)
- nixVersions.nix_2_28
- nixVersions.nix_2_28.debug
- nixVersions.nix_2_28.dev
- nixVersions.nix_2_28.doc
- nixVersions.nix_2_28.man
- nixVersions.nix_2_30
- nixVersions.nix_2_30.dev
- nixVersions.nix_2_30.doc
- nixVersions.nix_2_30.man
- nixVersions.nix_2_32
- nixVersions.nix_2_32.dev
- nixVersions.nix_2_32.doc
- nixVersions.nix_2_32.man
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
- nps
- nuget-to-json
- nurl
- nvfetcher
- omnix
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
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- system-manager
- terranix
- tests.devShellTools.nixos
- tests.dhall.generateDhallDirectoryPackage
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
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

---

Error logs: `x86_64-linux`

lua55Packages.luarocks-nix
<pre>unpacking source archive /nix/store/1ba5p2ls8ra9d13c5h8jp207lhmn3pk5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
configure flags: --prefix=/nix/store/d9qjr563j84qzj7854di45nlpb9lw944-luarocks-nix-0-unstable-2024-05-31

Configuring LuaRocks version 3.11.0...

Lua interpreter not found in $PATH
You may want to use the flags --with-lua, --with-lua-bin and/or --lua-version
Run ./configure --help for details.

configure failed.
</pre>

node2nix
<pre>Adding metadata fields to: node_modules/temp/package.json
Adding metadata fields to: node_modules/temp/node_modules/mkdirp/package.json
Adding metadata fields to: node_modules/temp/node_modules/rimraf/package.json
Adding metadata fields to: node_modules/tough-cookie/package.json
Adding metadata fields to: node_modules/tunnel-agent/package.json
Adding metadata fields to: node_modules/tweetnacl/package.json
Adding metadata fields to: node_modules/typedarray/package.json
Adding metadata fields to: node_modules/uid-number/package.json
Adding metadata fields to: node_modules/uri-js/package.json
Adding metadata fields to: node_modules/util-deprecate/package.json
Adding metadata fields to: node_modules/uuid/package.json
Adding metadata fields to: node_modules/validate-npm-package-license/package.json
Adding metadata fields to: node_modules/validate-npm-package-name/package.json
Adding metadata fields to: node_modules/verror/package.json
Adding metadata fields to: node_modules/verror/node_modules/core-util-is/package.json
Adding metadata fields to: node_modules/walk/package.json
Adding metadata fields to: node_modules/wide-align/package.json
Adding metadata fields to: node_modules/wrappy/package.json
Adding metadata fields to: node_modules/yallist/package.json
/nix/store/zkiy4zv8wz3v95bj6fdmkqwql8x1vnhb-stdenv-linux/setup: line 1811: npm: command not found</pre>
