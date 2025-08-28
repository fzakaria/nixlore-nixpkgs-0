From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_31: init at 2.31.0
Date: Thu, 28 Aug 2025 23:28:48 +0000
Message-ID: <437584.c3235249333@nixpkgs.nixlore.dev>
In-Reply-To: <437584@nixpkgs.nixlore.dev>
References: <437584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437584#issuecomment-3235249333
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437584`
Commit: `d75b88e3e58769efc519a83a91e310691454587b`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- kcl
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- sus-compiler

  :white_check_mark: 187 packages built:

- appvm
- attic-client
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc)
- chirpstack-concentratord
- colmena
- comma
- common-updater-scripts
- crate2nix
- crush
- devenv
- disko
- dub-to-nix
- dydisnix
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
- glpi-agent
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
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
- libnixxml
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mdwatch
- mlv-app
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixVersions.nix_2_28, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-eval-jobs.dev
- nix-fast-build
- nix-fast-build.dist
- nix-forecast
- nix-heuristic-gc
- nix-heuristic-gc.dist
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
- nix.debug (nixVersions.nix_2_28.debug, nixVersions.stable.debug)
- nix.dev (nixVersions.nix_2_28.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_28.doc, nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_28.man, nixVersions.stable.man)
- nixDependencies.boehmgc
- nixDependencies.boehmgc.debug
- nixDependencies.boehmgc.dev
- nixDependencies.boehmgc.doc
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest (nixVersions.nix_2_30)
- nixVersions.latest.dev (nixVersions.nix_2_30.dev)
- nixVersions.latest.doc (nixVersions.nix_2_30.doc)
- nixVersions.latest.man (nixVersions.nix_2_30.man)
- nixVersions.nix_2_29
- nixVersions.nix_2_29.dev
- nixVersions.nix_2_29.doc
- nixVersions.nix_2_29.man
- nixVersions.nix_2_31
- nixVersions.nix_2_31.dev
- nixVersions.nix_2_31.doc
- nixVersions.nix_2_31.man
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
- node2nix (nodePackages.node2nix)
- nodePackages_latest.node2nix
- nps
- nuget-to-json
- nuget-to-nix
- nurl
- nvfetcher
- omnix
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.nix-prefetch-github
- python312Packages.nix-prefetch-github.dist
- python312Packages.nix-prefetch-github.man
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- ragenix
- sbomnix
- sbomnix.dist
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.devShellTools.nixos
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- update-nix-fetchgit
- update-python-libraries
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

nixStatic
<pre>shrinking /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4/bin/nix-fetchers-tests
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4/bin/nix-flake-tests
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
checking for references to /build/ in /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4
stripping (with command x86_64-unknown-linux-musl-strip and flags -S -p) in  /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4/lib /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4/libexec /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/pgq854gz74p9h3rvc3qb8jappwgl0na0-nix-static-x86_64-unknown-linux-musl-2.28.4-dev
checking for references to /build/ in /nix/store/pgq854gz74p9h3rvc3qb8jappwgl0na0-nix-static-x86_64-unknown-linux-musl-2.28.4-dev...
patching script interpreter paths in /nix/store/pgq854gz74p9h3rvc3qb8jappwgl0na0-nix-static-x86_64-unknown-linux-musl-2.28.4-dev
stripping (with command x86_64-unknown-linux-musl-strip and flags -S -p) in  /nix/store/pgq854gz74p9h3rvc3qb8jappwgl0na0-nix-static-x86_64-unknown-linux-musl-2.28.4-dev/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/gcsmf78dv521c2mh3lqv6y7gl6gbssjm-nix-static-x86_64-unknown-linux-musl-2.28.4-doc
checking for references to /build/ in /nix/store/gcsmf78dv521c2mh3lqv6y7gl6gbssjm-nix-static-x86_64-unknown-linux-musl-2.28.4-doc...
patching script interpreter paths in /nix/store/gcsmf78dv521c2mh3lqv6y7gl6gbssjm-nix-static-x86_64-unknown-linux-musl-2.28.4-doc</pre>

sus-compiler
<pre>   |
24 | pub fn wire_name_self_latency(wire: &RealWire, use_latency: bool) -> Cow<'_, str> {
   |                                                                          +++

warning: hiding a lifetime that's elided elsewhere is confusing
   --> src/codegen/system_verilog.rs:574:34
    |
574 |     fn inline_constant_to_string(&self) -> Cow<str> {
    |                                  ^^^^^     -------- the same lifetime is hidden here
    |                                  |
    |                                  the lifetime is elided here
    |
    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `'_` for type paths
    |
574 |     fn inline_constant_to_string(&self) -> Cow<'_, str> {
    |                                                +++

warning: `sus_compiler` (bin "sus_compiler") generated 4 warnings
error: could not compile `sus_compiler` (bin "sus_compiler") due to 1 previous error; 4 warnings emitted</pre>
