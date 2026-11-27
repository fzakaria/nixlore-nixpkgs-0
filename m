From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Fri, 27 Nov 2026 11:23:29 +0000
Message-ID: <585467.r6087006179@nixpkgs.nixlore.dev>
In-Reply-To: <585467@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467#pullrequestreview-6087006179
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(Picked a random open PR to review.)

## Commentary

Lots of useful changes here, thank you!

A few code comments below, all of which should (I hope) be pretty straightforward. Additionally, the "esdb: 2020.12.07 -> 2026.02.25" commit doesn't comply with the AI guidelines: [you must identify the tool as well as the model and version](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#transparency)

## Checklists

Updated package review checklist
Based on https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-updates

- [x] Package versioning matches [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
- [x] Package name meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [ ] Commit text meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
    - *See comment above*
- [x] Maintainers notified
- [ ] Metadata meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
    - [x] Description (one sentence, no leading definite article, no package name, no terminal punctuation, factual)
    - [x] License (set and matches upstream)
    - [x] Source provenance (set if not building from source)
    - [x] Main program (set if appropriate)
    - [x] Maintainers set
- [x] Verify any changes to upstream source
- [ ] Non-trivial packaging decisions documented
    - *See code comments*
- [x] Patches upstreamed where possible
- [x] Typo &c. check
- [x] Checked with [`npb`](https://github.com/samestep/npb)
- [x] Executables verified

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 7387b85bd88ea125935fc231d98dbeec84ca33da → 3a42198914d9bfe71d7a54aa372130e248a2e987
```sh
npb -s x86_64-linux --base 7387b85bd88ea125935fc231d98dbeec84ca33da --head f1eb87cb77c10edd697b7872d0771be116d7dfaa --patch f1eb87cb77c10edd697b7872d0771be116d7dfaa...3a42198914d9bfe71d7a54aa372130e248a2e987
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ➖ · 1 package
- `scowl`

❌ → ❌ · 2 packages
- `nixos-install-tools.tests.nixos-tests.bcachefsEncryptedLatestKernel`
- `nixos-install-tools.tests.nixos-tests.bcachefsEncrypted`

✅ → ✅ · 58 packages (56 unique)
- `extra-container`
- `halfempty`
- `lixPackageSets.git.nix-init`
- `lixPackageSets.latest.nix-init` = `lixPackageSets.stable.nix-init` = `lixPackageSets.lix_2_95.nix-init`
- `lixPackageSets.lix_2_96.nix-init`
- `nix-init`
- `nixos-container.tests.containers-ephemeral`
- `nixos-container.tests.containers-imperative`
- `nixos-container.tests.containers-ip`
- `nixos-container.tests.containers-tmpfs`
- `nixos-container.tests.containers-unified-hierarchy`
- `nixos-container`
- `nixos-install-tools.tests.nixos-install-help`
- `nixos-install-tools.tests.nixos-tests.bcache`
- `nixos-install-tools.tests.nixos-tests.bcachefsMulti`
- `nixos-install-tools.tests.nixos-tests.bcachefsSimple`
- `nixos-install-tools.tests.nixos-tests.btrfsSimple`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvols`
- `nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback`
- `nixos-install-tools.tests.nixos-tests.clevisBcachefs`
- `nixos-install-tools.tests.nixos-tests.clevisLuksAskpassFallback`
- `nixos-install-tools.tests.nixos-tests.clevisLuksAskpass`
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
- `nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot`
- `nixos-install-tools.tests.nixos-tests.simple`
- `nixos-install-tools.tests.nixos-tests.stratisRoot`
- `nixos-install-tools.tests.nixos-tests.switchToFlake`
- `nixos-install-tools.tests.nixos-tests.swraid`
- `nixos-install-tools.tests.nixos-tests.zfsroot`
- `nixos-install-tools`
- `nixpkgs-manual`
- `tests.lib-tests`
- `tests.nixos-functions.nixos-test`

➖ → ✅ · 1 package
- `esdb`

<small>[My Nixpkgs reviewing templates](https://gist.github.com/me-and/a936c8a1b6f515d0fa261383e8344538)</small>
