From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: fix cross compile
Date: Sat, 11 Jul 2026 12:11:30 +0000
Message-ID: <537766.c4945630280@nixpkgs.nixlore.dev>
In-Reply-To: <537766@nixpkgs.nixlore.dev>
References: <537766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537766#issuecomment-4945630280
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537766`
Commit: `ca12f956496422789b0b10b3f71ea396d1d10388`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- pulsar

  :x: 1 package failed to build:

- lidarr

  :white_check_mark: 39 packages built:

- bundix
- cabal2nix
- crate2nix
- crystal2nix
- dub-to-nix
- git-lfs
- git-unroll
- git-xet
- github-backup
- github-desktop
- haskellPackages.cli-nix
- haskellPackages.nix-thunk
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- lixPackageSets.git.nix-update
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.lix_2_94.nix-update
- lon
- luarocks-packages-updater
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nixtamal
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library
- radarr
- sonarr
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater

---

lidarr
<pre>
should_not_be_valid_if_child_of_windows_folder: windows specific test
12:06:13.4 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---
12:06:13.4 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---

12:06:13.4 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---
12:06:13.4 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---

should_not_be_valid_if_set_to_windows_folder: windows specific test
NUnit Adapter 5.1.0.0: Test execution complete
  Skipped should_not_be_valid_if_child_of_windows_folder [&lt; 1 ms]
  Passed should_not_be_valid_if_set_to_bin_folder [&lt; 1 ms]
  Skipped should_not_be_valid_if_set_to_windows_folder [&lt; 1 ms]

Test Run Failed.
Total tests: 3058
     Passed: 3014
     Failed: 1
    Skipped: 43
 Total time: 5.0219 Minutes</pre>
