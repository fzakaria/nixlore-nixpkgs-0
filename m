From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: patch python package versions
Date: Sat, 31 Oct 2026 20:23:18 +0000
Message-ID: <581161.c6548679772@nixpkgs.nixlore.dev>
In-Reply-To: <581161@nixpkgs.nixlore.dev>
References: <581161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581161#issuecomment-6548679772
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 92fa71ad50d10000ae27f57e7ebe032511bcca75 → a9ad8d14e71d004e3a125a96f81c4a50c28b0016

Expand this for a reproducible command.
```sh
npb --base 92fa71ad50d10000ae27f57e7ebe032511bcca75 --head cf9712876fb9b5f51cc648cf2f06730cbdd8eb86 --patch cf9712876fb9b5f51cc648cf2f06730cbdd8eb86...a9ad8d14e71d004e3a125a96f81c4a50c28b0016 -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

🚫 → ❌ · 2 packages
- `python313Packages.rbtools`
- `python314Packages.rbtools`

❌ → ❌ · 3 packages
- `lon`
-  `system-manager`
- `system-manager.tests.latest-nix`

🚫 → 🚫 · 5 packages
- `nixStatic.tests.nixpkgs-lib`
- `nixStatic.tests.pkg-config`
- `nixStatic`
- `sbomnix`
- `tests.pkg-config.defaultPkgConfigPackages.tests-combined`

✅ → ✅ · 149 packages (135 unique)
- `age-plugin-se`
- `appvm`
- `attic-client`
- `bundix`
- `cached-nix-shell`
- `cachix`
- `cgtcalc`
- `comma`
- `common-updater-scripts`
- `container`
- `crate2nix`
- `darwin.linux-builder-vz`
- `darwin.linux-builder-x86_64`
- `darwin.linux-builder`
- `devenv.tests.version`
- `devenv`
- `dhall-nix`
- `dhall-nixpkgs`
- `disko.tests.version`
- `disko`
- `dub-to-nix`
- `dydisnix`
- `gclient2nix`
- `haskellPackages.cabal2nix-unstable`
- `haskellPackages.cachix`
- `haskellPackages.cli-nix`
- `haskellPackages.dhall-nix`
- `haskellPackages.dhall-nixpkgs`
- `haskellPackages.distribution-nixpkgs-unstable`
- `haskellPackages.hercules-ci-agent`
- `haskellPackages.hercules-ci-cli`
- `haskellPackages.hercules-ci-cnix-expr`
- `haskellPackages.hercules-ci-cnix-store`
- `haskellPackages.hnix`
- `haskellPackages.language-nix-unstable`
- `haskellPackages.nix-paths`
- `haskellPackages.nix-thunk`
- `haskellPackages.nvfetcher`
- `haskellPackages.update-nix-fetchgit`
- `hci`
- `hercules-ci-agent.tests.version`
- `hercules-ci-agent`
- `home-manager`
- `json-schema-for-humans`
- `libnixxml`
- `lua51Packages.luarocks-nix`
- `lua53Packages.luarocks-nix`
- `lua54Packages.luarocks-nix`
- `lua55Packages.luarocks-nix`
- `luajitPackages.luarocks-nix`
- `luarocks-nix` = `lua52Packages.luarocks-nix`
- `luarocks-packages-updater`
- `lux-cli`
- `mdbook-graphviz`
- `niks3`
- `nil`
- `nim_lk`
- `nix-bundle`
- `nix-direnv`
- `nix-du`
- `nix-forecast`
- `nix-index`
- `nix-init`
- `nix-pin`
- `nix-prefetch-docker`
- `nix-prefetch-github`
- `nix-prefetch`
- `nix-required-mounts`
- `nix-template`
- `nix-update`
- `nix-visualize`
- `nix-web`
- `nix.tests.nixpkgs-lib` = `nixVersions.stable.tests.nixpkgs-lib` = `nixVersions.nix_2_34.tests.nixpkgs-lib`
- `nix.tests.pkg-config` = `nixVersions.stable.tests.pkg-config` = `nixVersions.nix_2_34.tests.pkg-config`
- `nixVersions.git.tests.nixpkgs-lib`
- `nixVersions.git.tests.pkg-config`
- `nixVersions.git`
- `nixVersions.latest.tests.nixpkgs-lib` = `nixVersions.nix_2_35.tests.nixpkgs-lib`
- `nixVersions.latest.tests.pkg-config` = `nixVersions.nix_2_35.tests.pkg-config`
- `nixVersions.latest` = `nixVersions.nix_2_35`
- `nix` = `nixVersions.stable` = `nixVersions.nix_2_34`
- `nixci`
- `nixos-anywhere`
- `nixos-generators`
- `nixos-option`
- `nixos-rebuild-ng.tests.repl`
- `nixos-rebuild-ng`
- `nixos-shell`
- `nixpkgs-hammering`
- `nixpkgs-reviewFull`
- `nixpkgs-review`
- `nixtamal.tests.version`
- `nixtamal`
- `nixtract.tests.version`
- `nixtract`
- `npc`
- `npins`
- `nps`
- `nuget-to-json`
- `nurl`
- `nvfetcher`
- `omnix`
- `prefetch-swiftpm-deps` = `swiftPackages.prefetch-swiftpm-deps`
- `python313Packages.nix-kernel`
- `python313Packages.nix-prefetch-github`
- `python313Packages.nixpkgs-updaters-library`
- `python314Packages.nix-kernel`
- `python314Packages.nix-prefetch-github`
- `python314Packages.nixpkgs-updaters-library`
- `ragenix`
- `sourcekit-lsp` = `swiftPackages.sourcekit-lsp`
- `swift-format` = `swiftPackages.swift-format`
- `swiftPackages.swift-docc`
- `swiftPackages.swiftly`
- `swiftpm2nix` = `swiftPackages.swiftpm2nix`
- `terranix`
- `tests.dhall.generateDhallDirectoryPackage`
- `tests.fetchgit.cached-prefetch-avoids-fetch`
- `tests.fetchgit.prefetch-git-no-add-path`
- `tests.haskell.cabalSdist.hercules-ci-cnix-store`
- `tests.lib-tests`
- `tests.pkg-config.defaultPkgConfigPackages.nix-cmd`
- `tests.pkg-config.defaultPkgConfigPackages.nix-expr`
- `tests.pkg-config.defaultPkgConfigPackages.nix-main`
- `tests.pkg-config.defaultPkgConfigPackages.nix-store`
- `tests.pkgs-lib.formats-tests`
- `tests.pkgs-lib.formats`
- `update-nix-fetchgit`
- `update-python-libraries`
- `vimPlugins.cmp-nixpkgs-maintainers`
- `vimPluginsUpdater`
- `vulnix`
- `wp4nix`
- `xcodes`
- `zon2nix`

🚫 → ✅ · 2 packages
- `python313Packages.stups-pierone`
- `python314Packages.stups-pierone`

❌ → ✅ · 18 packages
- `python313Packages.cinemagoer`
- `python313Packages.json-schema-for-humans`
- `python313Packages.planetary-computer`
- `python313Packages.pydiffx`
- `python313Packages.pyfcm`
- `python313Packages.python-tsp`
- `python313Packages.quantulum3`
- `python313Packages.sharp-aquos-rc`
- `python313Packages.stups-zign`
- `python314Packages.cinemagoer`
- `python314Packages.json-schema-for-humans`
- `python314Packages.planetary-computer`
- `python314Packages.pydiffx`
- `python314Packages.pyfcm`
- `python314Packages.python-tsp`
- `python314Packages.quantulum3`
- `python314Packages.sharp-aquos-rc`
- `python314Packages.stups-zign`

❔ → ❔ · 9 packages (8 unique)
- `darwin.linux-builder-vz.tests.store-gc`
- `nix-required-mounts.tests.nix-required-mounts`
- `nixos-option.tests.installer-simpleUefiSystemdBoot`
- `nixos-rebuild-ng.tests.nixos-rebuild-target-host`
- `tests.testers.lycheeLinkCheck.network`
- `tests.testers.nixosTest-example`
- `tests.testers.runNixOSTest-example` = `tests.testers.runNixOSTest-extendNixOS`
- `tests.trivial-builders.references`
