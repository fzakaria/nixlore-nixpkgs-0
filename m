From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] {nix,lix}: disable more flaky darwin tests, remove unused boehmgc patch
Date: Thu, 22 Jan 2026 19:16:42 +0000
Message-ID: <482684.c3786238347@nixpkgs.nixlore.dev>
In-Reply-To: <482684@nixpkgs.nixlore.dev>
References: <482684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482684#issuecomment-3786238347
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482684`
Commit: `702fc5d6e71ada8f5c1566f35e819790ccdd15ba`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 12 packages failed to build:

- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- hci
- hci.doc
- hercules-ci-agent
- libnixxml
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 186 packages built:

- appvm
- attic-client
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc)
- colmena
- comma
- common-updater-scripts
- corto
- crate2nix
- crush
- darwin.linux-builder
- darwin.linux-builder-x86_64
- devenv
- dhall-nix
- dhall-nixpkgs
- dub-to-nix
- dydisnix
- gcalcli
- gcalcli.dist
- gclient2nix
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
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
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
- nix-serve-ng (haskellPackages.nix-serve-ng)
- nix-serve-ng.doc (haskellPackages.nix-serve-ng.doc)
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- home-manager
- kcl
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
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixVersions.nix_2_31, nixVersions.stable)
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
- nix-template
- nix-unit
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixVersions.nix_2_31.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_31.doc, nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_31.man, nixVersions.stable.man)
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest (nixVersions.nix_2_32)
- nixVersions.latest.dev (nixVersions.nix_2_32.dev)
- nixVersions.latest.doc (nixVersions.nix_2_32.doc)
- nixVersions.latest.man (nixVersions.nix_2_32.man)
- nixVersions.nix_2_28
- nixVersions.nix_2_28.dev
- nixVersions.nix_2_28.doc
- nixVersions.nix_2_28.man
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
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- ragenix
- sbomnix
- sbomnix.dist
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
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
- zon2nix

---

Error logs: `aarch64-darwin`

haskellPackages.hercules-ci-agent
<pre>[24 of 36] Compiling Hercules.Agent.Store ( src/Hercules/Agent/Store.hs, dist/build/Hercules/Agent/Store.o, dist/build/Hercules/Agent/Store.dyn_o )
[25 of 36] Compiling Hercules.Agent.WorkerProtocol.ViaJSON ( src/Hercules/Agent/WorkerProtocol/ViaJSON.hs, dist/build/Hercules/Agent/WorkerProtocol/ViaJSON.o, dist/build/Hercules/Agent/WorkerProtocol/ViaJSON.dyn_o )
[26 of 36] Compiling Hercules.Agent.WorkerProtocol.Event ( src/Hercules/Agent/WorkerProtocol/Event.hs, dist/build/Hercules/Agent/WorkerProtocol/Event.o, dist/build/Hercules/Agent/WorkerProtocol/Event.dyn_o )
[27 of 36] Compiling Hercules.Agent.WorkerProtocol.Command.Eval ( src/Hercules/Agent/WorkerProtocol/Command/Eval.hs, dist/build/Hercules/Agent/WorkerProtocol/Command/Eval.o, dist/build/Hercules/Agent/WorkerProtocol/Command/Eval.dyn_o )
[28 of 36] Compiling Hercules.Agent.WorkerProtocol.WorkerConfig ( src/Hercules/Agent/WorkerProtocol/WorkerConfig.hs, dist/build/Hercules/Agent/WorkerProtocol/WorkerConfig.o, dist/build/Hercules/Agent/WorkerProtocol/WorkerConfig.dyn_o )
[29 of 36] Compiling Hercules.Effect.Container ( src/Hercules/Effect/Container.hs, dist/build/Hercules/Effect/Container.o, dist/build/Hercules/Effect/Container.dyn_o )
src/Hercules/Effect/Container.hs:151:30: warning: [8;;https://errors.haskell.org/messages/GHC-68441GHC-684418;;] [-Wdeprecations]
    In the use of ‘hGetLine’ (imported from Data.ByteString):
    Deprecated: &quot;Deprecated since @bytestring-0.12@. Use &#x27;Data.ByteString.Char8.hGetLine&#x27; instead. (Functions that rely on ASCII encodings belong in &quot;Data.ByteString.Char8&quot;)&quot;
    |
151 |                   handleEOF (BS.hGetLine master) &gt;&gt;= \case
    |                              ^^^^^^^^^^^

[30 of 36] Compiling Hercules.Secrets ( src/Hercules/Secrets.hs, dist/build/Hercules/Secrets.o, dist/build/Hercules/Secrets.dyn_o )
[31 of 36] Compiling Hercules.Agent.WorkerProtocol.Command.Effect ( src/Hercules/Agent/WorkerProtocol/Command/Effect.hs, dist/build/Hercules/Agent/WorkerProtocol/Command/Effect.o, dist/build/Hercules/Agent/WorkerProtocol/Command/Effect.dyn_o )
[32 of 36] Compiling Hercules.Agent.WorkerProtocol.Command ( src/Hercules/Agent/WorkerProtocol/Command.hs, dist/build/Hercules/Agent/WorkerProtocol/Command.o, dist/build/Hercules/Agent/WorkerProtocol/Command.dyn_o )
[33 of 36] Compiling Hercules.UserException ( src/Hercules/UserException.hs, dist/build/Hercules/UserException.o, dist/build/Hercules/UserException.dyn_o )
[34 of 36] Compiling Paths_hercules_ci_agent ( dist/build/autogen/Paths_hercules_ci_agent.hs, dist/build/Paths_hercules_ci_agent.o, dist/build/Paths_hercules_ci_agent.dyn_o )
[35 of 36] Compiling Hercules.Agent.WorkerProcess ( src/Hercules/Agent/WorkerProcess.hs, dist/build/Hercules/Agent/WorkerProcess.o, dist/build/Hercules/Agent/WorkerProcess.dyn_o )
[36 of 36] Compiling Hercules.Effect  ( src/Hercules/Effect.hs, dist/build/Hercules/Effect.o, dist/build/Hercules/Effect.dyn_o )</pre>

libnixxml
<pre>============================================================================
# TOTAL: 5
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0
============================================================================
See tests/generic/test-suite.log for debugging.
============================================================================
make[4]: *** [Makefile:535: test-suite.log] Error 1
make[4]: Leaving directory &#x27;/nix/var/nix/builds/nix-1018-2708476487/source/tests/generic&#x27;
make[3]: *** [Makefile:670: check-TESTS] Error 2
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-1018-2708476487/source/tests/generic&#x27;
make[2]: *** [Makefile:770: check-am] Error 2
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-1018-2708476487/source/tests/generic&#x27;
make[1]: *** [Makefile:363: check-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-1018-2708476487/source/tests&#x27;
make: *** [Makefile:397: check-recursive] Error 1</pre>
