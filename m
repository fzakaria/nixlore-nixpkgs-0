From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-lfs: 3.7.0 -> 3.7.1
Date: Fri, 17 Oct 2025 08:35:46 +0000
Message-ID: <452865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452865
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-26625.

Changes:
https://github.com/git-lfs/git-lfs/releases/tag/v3.7.1

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452865`
Commit: `e839548206c904d0b2ea2d0a1dab4068bb24ce4d`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- pulsar

  :x: 1 package failed to build:

- makehuman

  :white_check_mark: 58 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- crate2nix
- crush
- crystal2nix
- dub-to-nix
- envision
- gcalcli
- gcalcli.dist
- git-lfs
- git-unroll
- github-backup
- github-backup.dist
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_93.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist, lixPackageSets.stable.nix-update.dist)
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mdwatch
- mlv-app
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- outline
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.pkgs-lib
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- xosd-xft
- yarn2nix

---

Error logs: `x86_64-linux`

makehuman
<pre>unpacking source archive /nix/store/6jsac8yxp5i1z0m9qafr9cczfkfvl7kd-makehuman-assets-source
source root is .
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/build/makehuman-final/makehuman /build/makehuman-final
/build/makehuman-final/makehuman/lib/getpath.py:152: SyntaxWarning: invalid escape sequence '\D'
  value, type_ = "%USERPROFILE%\Documents", winreg.REG_EXPAND_SZ
Traceback (most recent call last):
  File "/build/makehuman-final/makehuman/./compile_targets.py", line 74, in <module>
    np.save(lpath, makehuman.getAssetLicense().toNumpyString())
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/build/makehuman-final/makehuman/makehuman.py", line 408, in toNumpyString
    return _packStringDict(self.asDict())
  File "/build/makehuman-final/makehuman/makehuman.py", line 404, in _packStringDict
    text = np.fromstring(text, dtype='S1')
ValueError: The binary mode of fromstring is removed, use frombuffer instead</pre>

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/452865
base-commit: 03fc69e930c61d64a0f2206f5740310f1368c7d4
