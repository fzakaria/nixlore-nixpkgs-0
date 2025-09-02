From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: cmd-interrupt test tries to `SIGINT` itself, is flaky as a result (take 2, staging edition)
Date: Tue, 02 Sep 2025 15:52:39 +0000
Message-ID: <439594.c3245912089@nixpkgs.nixlore.dev>
In-Reply-To: <439594@nixpkgs.nixlore.dev>
References: <439594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439594#issuecomment-3245912089
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439594 --checkout commit`
Commit: `56551e3e23e2158e4bd6e79745f793c845cdfd1f`

---
### `x86_64-linux`

  :fast_forward: 15 packages marked as broken and skipped:

- lixPackageSets.lix_2_90.colmena
- lixPackageSets.lix_2_90.lix
- lixPackageSets.lix_2_90.lix.debug
- lixPackageSets.lix_2_90.lix.dev
- lixPackageSets.lix_2_90.lix.devdoc
- lixPackageSets.lix_2_90.lix.doc
- lixPackageSets.lix_2_90.lix.man
- lixPackageSets.lix_2_90.nix-direnv
- lixPackageSets.lix_2_90.nix-eval-jobs
- lixPackageSets.lix_2_90.nix-fast-build
- lixPackageSets.lix_2_90.nix-fast-build.dist
- lixPackageSets.lix_2_90.nix-serve-ng
- lixPackageSets.lix_2_90.nixpkgs-review
- lixPackageSets.lix_2_90.nixpkgs-review.dist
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

  :white_check_mark: 253 packages built:

- appvm
- attic-client
- bmake
- bmake.man
- bower2nix
- bozohttpd
- bozohttpd-minimal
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
- crate2nix
- crush
- devenv
- disko
- dub-to-nix
- dydisnix
- fastchess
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
- kgt
- kgt.bin
- kgt.doc
- libfsm
- libfsm.dev
- libfsm.lib
- libnixxml
- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_93.lix, lixPackageSets.stable.lix)
- lix.debug (lixPackageSets.latest.lix.debug, lixPackageSets.lix_2_93.lix.debug, lixPackageSets.stable.lix.debug)
- lix.dev (lixPackageSets.latest.lix.dev, lixPackageSets.lix_2_93.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.latest.lix.devdoc, lixPackageSets.lix_2_93.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.latest.lix.doc, lixPackageSets.lix_2_93.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.latest.lix.man, lixPackageSets.lix_2_93.lix.man, lixPackageSets.stable.lix.man)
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
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_93.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_93.nix-direnv, lixPackageSets.stable.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_93.nix-eval-jobs, lixPackageSets.stable.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_93.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_93.nix-fast-build.dist, lixPackageSets.stable.nix-fast-build.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_93.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_93.nixpkgs-review.dist, lixPackageSets.stable.nixpkgs-review.dist)
- lixPackageSets.lix_2_91.colmena
- lixPackageSets.lix_2_91.lix
- lixPackageSets.lix_2_91.lix.debug
- lixPackageSets.lix_2_91.lix.dev
- lixPackageSets.lix_2_91.lix.devdoc
- lixPackageSets.lix_2_91.lix.doc
- lixPackageSets.lix_2_91.lix.man
- lixPackageSets.lix_2_91.nix-direnv
- lixPackageSets.lix_2_91.nix-eval-jobs
- lixPackageSets.lix_2_91.nix-fast-build
- lixPackageSets.lix_2_91.nix-fast-build.dist
- lixPackageSets.lix_2_91.nix-serve-ng
- lixPackageSets.lix_2_91.nixpkgs-review
- lixPackageSets.lix_2_91.nixpkgs-review.dist
- lixPackageSets.lix_2_92.colmena
- lixPackageSets.lix_2_92.lix
- lixPackageSets.lix_2_92.lix.debug
- lixPackageSets.lix_2_92.lix.dev
- lixPackageSets.lix_2_92.lix.devdoc
- lixPackageSets.lix_2_92.lix.doc
- lixPackageSets.lix_2_92.lix.man
- lixPackageSets.lix_2_92.nix-direnv
- lixPackageSets.lix_2_92.nix-eval-jobs
- lixPackageSets.lix_2_92.nix-fast-build
- lixPackageSets.lix_2_92.nix-fast-build.dist
- lixPackageSets.lix_2_92.nix-serve-ng
- lixPackageSets.lix_2_92.nixpkgs-review
- lixPackageSets.lix_2_92.nixpkgs-review.dist
- lixStatic
- lixStatic.dev
- lowdown (lowdown-unsandboxed)
- lowdown.dev (lowdown-unsandboxed.dev)
- lowdown.lib (lowdown-unsandboxed.lib)
- lowdown.man (lowdown-unsandboxed.man)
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
<pre>shrinking /nix/store/8q9063145q04ljjjgbfpidnjnrbd5rqg-nix-static-x86_64-unknown-linux-musl-2.28.4/bin/nix-fetchers-tests
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
shrinking /nix/store/8q9063145q04ljjjgbfpidnjnrbd5rqg-nix-static-x86_64-unknown-linux-musl-2.28.4/bin/nix-flake-tests
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
checking for references to /build/ in /nix/store/8q9063145q04ljjjgbfpidnjnrbd5rqg-nix-static-x86_64-unknown-linux-musl-2.28.4...
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
patching script interpreter paths in /nix/store/8q9063145q04ljjjgbfpidnjnrbd5rqg-nix-static-x86_64-unknown-linux-musl-2.28.4
stripping (with command x86_64-unknown-linux-musl-strip and flags -S -p) in  /nix/store/8q9063145q04ljjjgbfpidnjnrbd5rqg-nix-static-x86_64-unknown-linux-musl-2.28.4/lib /nix/store/8q9063145q04ljjjgbfpidnjnrbd5rqg-nix-static-x86_64-unknown-linux-musl-2.28.4/libexec /nix/store/8q9063145q04ljjjgbfpidnjnrbd5rqg-nix-static-x86_64-unknown-linux-musl-2.28.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/6vx3lvwiaj8ycn63gxy2pxd6kxndmvry-nix-static-x86_64-unknown-linux-musl-2.28.4-dev
checking for references to /build/ in /nix/store/6vx3lvwiaj8ycn63gxy2pxd6kxndmvry-nix-static-x86_64-unknown-linux-musl-2.28.4-dev...
patching script interpreter paths in /nix/store/6vx3lvwiaj8ycn63gxy2pxd6kxndmvry-nix-static-x86_64-unknown-linux-musl-2.28.4-dev
stripping (with command x86_64-unknown-linux-musl-strip and flags -S -p) in  /nix/store/6vx3lvwiaj8ycn63gxy2pxd6kxndmvry-nix-static-x86_64-unknown-linux-musl-2.28.4-dev/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/gfnai82byhcvk10plxspb2dccv64wggx-nix-static-x86_64-unknown-linux-musl-2.28.4-doc
checking for references to /build/ in /nix/store/gfnai82byhcvk10plxspb2dccv64wggx-nix-static-x86_64-unknown-linux-musl-2.28.4-doc...
patching script interpreter paths in /nix/store/gfnai82byhcvk10plxspb2dccv64wggx-nix-static-x86_64-unknown-linux-musl-2.28.4-doc</pre>

sus-compiler
<pre>   |
24 | pub fn wire_name_self_latency(wire: &amp;RealWire, use_latency: bool) -&gt; Cow&lt;&#x27;_, str&gt; {
   |                                                                          +++

warning: hiding a lifetime that&#x27;s elided elsewhere is confusing
   --&gt; src/codegen/system_verilog.rs:574:34
    |
574 |     fn inline_constant_to_string(&amp;self) -&gt; Cow&lt;str&gt; {
    |                                  ^^^^^     -------- the same lifetime is hidden here
    |                                  |
    |                                  the lifetime is elided here
    |
    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `&#x27;_` for type paths
    |
574 |     fn inline_constant_to_string(&amp;self) -&gt; Cow&lt;&#x27;_, str&gt; {
    |                                                +++

warning: `sus_compiler` (bin &quot;sus_compiler&quot;) generated 4 warnings
error: could not compile `sus_compiler` (bin &quot;sus_compiler&quot;) due to 1 previous error; 4 warnings emitted</pre>
