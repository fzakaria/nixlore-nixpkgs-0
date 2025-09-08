From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Mon, 08 Sep 2025 12:02:18 +0000
Message-ID: <440681.c3265970020@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3265970020
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440681 --checkout commit`
Commit: `62f82d6a8f43914978b6dd310d6f060183ab24b7`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 7 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- haskellPackages.cabal2nix-unstable
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 112 packages built:

- appvm
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- colmena
- comma
- common-updater-scripts
- crate2nix
- crush
- dub-to-nix
- dydisnix
- gcalcli
- gcalcli.dist
- gclient2nix
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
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
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mdwatch
- nil
- nim_lk
- niv (niv.bin, niv.data)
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
- nix-template
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nixci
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
- nixtract
- node2nix (nodePackages.node2nix)
- nodePackages_latest.node2nix
- nps
- nuget-to-json
- nurl
- nvfetcher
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
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- zon2nix

---

Error logs: `aarch64-darwin`

haskellPackages.cabal2nix-unstable
<pre>1 of 1 test suites (1 of 1 test cases) passed.
Running phase: haddockPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;haddockPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Installing library in /nix/store/qv4k9v1vq4bab014xr8rk4psfypwrd6q-cabal2nix-unstable-2025-06-14/lib/ghc-9.8.4/lib/aarch64-osx-ghc-9.8.4/cabal2nix-2.20.1-36qNzpa4bCH4cw4GaqqfIJ
Installing executable cabal2nix in /nix/store/qv4k9v1vq4bab014xr8rk4psfypwrd6q-cabal2nix-unstable-2025-06-14/bin
Warning: The directory
/nix/store/qv4k9v1vq4bab014xr8rk4psfypwrd6q-cabal2nix-unstable-2025-06-14/bin
is not in the system search path.
Installing executable hackage2nix in /nix/store/qv4k9v1vq4bab014xr8rk4psfypwrd6q-cabal2nix-unstable-2025-06-14/bin
Warning: The directory
/nix/store/qv4k9v1vq4bab014xr8rk4psfypwrd6q-cabal2nix-unstable-2025-06-14/bin
is not in the system search path.
Registering library for cabal2nix-2.20.1..
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/var/nix/builds/nix-build-cabal2nix-unstable-2025-06-14.drv-78604-3231760912/ in /nix/store/qv4k9v1vq4bab014xr8rk4psfypwrd6q-cabal2nix-unstable-2025-06-14...
patching script interpreter paths in /nix/store/qv4k9v1vq4bab014xr8rk4psfypwrd6q-cabal2nix-unstable-2025-06-14
stripping (with command strip and flags -S) in  /nix/store/qv4k9v1vq4bab014xr8rk4psfypwrd6q-cabal2nix-unstable-2025-06-14/lib /nix/store/qv4k9v1vq4bab014xr8rk4psfypwrd6q-cabal2nix-unstable-2025-06-14/bin</pre>
