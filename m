From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: patch python package versions
Date: Sat, 31 Oct 2026 19:48:26 +0000
Message-ID: <581161.c6548304881@nixpkgs.nixlore.dev>
In-Reply-To: <581161@nixpkgs.nixlore.dev>
References: <581161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581161#issuecomment-6548304881
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 92fa71ad50d10000ae27f57e7ebe032511bcca75 → a9ad8d14e71d004e3a125a96f81c4a50c28b0016

Expand this for a reproducible command.
```sh
npb --base 92fa71ad50d10000ae27f57e7ebe032511bcca75 --head cf9712876fb9b5f51cc648cf2f06730cbdd8eb86 --patch cf9712876fb9b5f51cc648cf2f06730cbdd8eb86...a9ad8d14e71d004e3a125a96f81c4a50c28b0016 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ❌ · 2 packages
- `python313Packages.rbtools`
- `python314Packages.rbtools`

❌ → ❌ · 6 packages
- `nixos-install-tools.tests.nixos-tests.bcachefsEncryptedLatestKernel`
- `nixos-install-tools.tests.nixos-tests.bcachefsEncryptedRcKernel`
- `nixos-install-tools.tests.nixos-tests.bcachefsEncrypted`
- `nixos-install-tools.tests.nixos-tests.clevisBcachefs`
- `nixos-install-tools.tests.nixos-tests.clevisLuksAskpassFallback`
- `nixos-install-tools.tests.nixos-tests.clevisLuksAskpass`

🚫 → 🚫 · 11 packages (8 unique)
- `nix.tests.nixi686` = `nixVersions.stable.tests.nixi686` = `nixVersions.nix_2_34.tests.nixi686`
- `nixStatic.tests.nixi686`
- `nixStatic.tests.nixpkgs-lib`
- `nixStatic.tests.pkg-config`
- `nixStatic`
- `nixVersions.git.tests.nixi686`
- `nixVersions.latest.tests.nixi686` = `nixVersions.nix_2_35.tests.nixi686`
- `sbomnix`

✅ → ✅ · 224 packages (192 unique)
- `age-plugin-se`
- `appvm`
- `attic-client.tests.atticd`
- `attic-client`
- `bundix`
- `cached-nix-shell`
- `cachix`
- `cgtcalc`
- `comma`
- `common-updater-scripts`
- `crate2nix`
- `devenv.tests.version`
- `devenv`
- `dhall-nix`
- `dhall-nixpkgs`
- `disko.tests.version`
- `disko`
- `dub-to-nix`
- `dydisnix`
- `fusioninventory-agent`
- `gclient2nix`
- `glpi-agent`
- `gradient`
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
- `lon`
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
- `nix-binary-cache`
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
- `nix-required-mounts.tests.eval-nvidia-gpu-preset`
- `nix-required-mounts.tests.nix-required-mounts`
- `nix-required-mounts`
- `nix-serve.tests.nix-serve-ssh`
- `nix-serve.tests.nix-serve`
- `nix-serve`
- `nix-template`
- `nix-update`
- `nix-visualize`
- `nix-web`
- `nix.tests.misc` = `nixVersions.git.tests.misc` = `nixVersions.latest.tests.misc` = `nixVersions.stable.tests.misc` = `nixVersions.nix_2_34.tests.misc` = `nixVersions.nix_2_35.tests.misc`
- `nix.tests.nixpkgs-lib` = `nixVersions.stable.tests.nixpkgs-lib` = `nixVersions.nix_2_34.tests.nixpkgs-lib`
- `nix.tests.pkg-config` = `nixVersions.stable.tests.pkg-config` = `nixVersions.nix_2_34.tests.pkg-config`
- `nix.tests.simpleUefiSystemdBoot` = `nixVersions.git.tests.simpleUefiSystemdBoot` = `nixVersions.latest.tests.simpleUefiSystemdBoot` = `nixVersions.stable.tests.simpleUefiSystemdBoot` = `nixVersions.nix_2_34.tests.simpleUefiSystemdBoot` = `nixVersions.nix_2_35.tests.simpleUefiSy`
- `nix.tests.upgrade` = `nixVersions.git.tests.upgrade` = `nixVersions.latest.tests.upgrade` = `nixVersions.stable.tests.upgrade` = `nixVersions.nix_2_34.tests.upgrade` = `nixVersions.nix_2_35.tests.upgrade`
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
- `nixos-install-tools.tests.nixos-install-help`
- `nixos-install-tools.tests.nixos-tests.bcache`
- `nixos-install-tools.tests.nixos-tests.bcachefsMulti`
- `nixos-install-tools.tests.nixos-tests.bcachefsSimple`
- `nixos-install-tools.tests.nixos-tests.btrfsSimple`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvols`
- `nixos-install-tools.tests.nixos-tests.clevisLuksFallback`
- `nixos-install-tools.tests.nixos-tests.clevisLuks`
- `nixos-install-tools.tests.nixos-tests.clevisZfsFallback`
- `nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback`
- `nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset`
- `nixos-install-tools.tests.nixos-tests.clevisZfs`
- `nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile`
- `nixos-install-tools.tests.nixos-tests.fullDiskEncryption`
- `nixos-install-tools.tests.nixos-tests.gptAutoRoot`
- `nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios`
- `nixos-install-tools.tests.nixos-tests.luksroot-format1`
- `nixos-install-tools.tests.nixos-tests.luksroot-format2`
- `nixos-install-tools.tests.nixos-tests.luksroot`
- `nixos-install-tools.tests.nixos-tests.lvm`
- `nixos-install-tools.tests.nixos-tests.separateBootFat`
- `nixos-install-tools.tests.nixos-tests.separateBootZfs`
- `nixos-install-tools.tests.nixos-tests.separateBoot`
- `nixos-install-tools.tests.nixos-tests.simpleLabels`
- `nixos-install-tools.tests.nixos-tests.simpleProvided`
- `nixos-install-tools.tests.nixos-tests.simpleSpecialised`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrub`
- `nixos-install-tools.tests.nixos-tests.simple`
- `nixos-install-tools.tests.nixos-tests.stratisRoot`
- `nixos-install-tools.tests.nixos-tests.switchToFlake`
- `nixos-install-tools.tests.nixos-tests.swraid`
- `nixos-install-tools.tests.nixos-tests.zfsroot`
- `nixos-install-tools`
- `nixos-option`
- `nixos-rebuild-ng.tests.nixos-rebuild-specialisations`
- `nixos-rebuild-ng.tests.nixos-rebuild-store-path`
- `nixos-rebuild-ng.tests.repl`
- `nixos-rebuild-ng`
- `nixos-shell`
- `nixpkgs-hammering`
- `nixpkgs-reviewFull`
- `nixpkgs-review`
- `nixseparatedebuginfod2.tests.nixseparatedebuginfod2`
- `nixseparatedebuginfod2`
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
- `system-manager.tests.latest-nix`
- `system-manager`
- `terranix`
- `tests.dhall.generateDhallDirectoryPackage`
- `tests.fetchgit.cached-prefetch-avoids-fetch`
- `tests.fetchgit.prefetch-git-no-add-path`
- `tests.haskell.cabalSdist.hercules-ci-cnix-store`
- `tests.lib-tests`
- `tests.nixos-functions.nixos-test`
- `tests.pkg-config.defaultPkgConfigPackages.nix-cmd`
- `tests.pkg-config.defaultPkgConfigPackages.nix-expr`
- `tests.pkg-config.defaultPkgConfigPackages.nix-main`
- `tests.pkg-config.defaultPkgConfigPackages.nix-store`
- `tests.pkg-config.defaultPkgConfigPackages.tests-combined`
- `tests.pkgs-lib.formats-tests`
- `tests.pkgs-lib.formats`
- `tests.testers.lycheeLinkCheck.network`
- `tests.testers.nixosTest-example`
- `tests.testers.runNixOSTest-example` = `tests.testers.runNixOSTest-extendNixOS`
- `tests.trivial-builders.references`
- `update-nix-fetchgit`
- `update-python-libraries`
- `vimPlugins.cmp-nixpkgs-maintainers`
- `vimPluginsUpdater`
- `vulnix`
- `wp4nix`
- `zon2nix`

🚫 → ✅ · 2 packages
- `python313Packages.stups-pierone`
- `python314Packages.stups-pierone`

❌ → ✅ · 20 packages
- `nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback`
- `nixos-rebuild-ng.tests.nixos-rebuild-target-host`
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
