From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `optional cond [...]`
Date: Tue, 08 Sep 2026 23:49:03 +0000
Message-ID: <560097.c5593535111@nixpkgs.nixlore.dev>
In-Reply-To: <560097@nixpkgs.nixlore.dev>
References: <560097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560097#issuecomment-5593535111
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · d6524aaca2ff07876657ae2b323f24be4874944b → a6479a6e32120bf4c7ba38dc7dcac88f80527385

Expand this for a reproducible command.
```sh
npb --base d6524aaca2ff07876657ae2b323f24be4874944b --head 74dbd92fad34ef62b2e722a0e8d64388020ca0b4 --patch 74dbd92fad34ef62b2e722a0e8d64388020ca0n
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 39 packages
- `nixos-install-tools.tests.nixos-install-help`
- `nixos-install-tools.tests.nixos-tests.bcache`
- `nixos-install-tools.tests.nixos-tests.bcachefsEncrypted`
- `nixos-install-tools.tests.nixos-tests.bcachefsMulti`
- `nixos-install-tools.tests.nixos-tests.bcachefsSimple`
- `nixos-install-tools.tests.nixos-tests.btrfsSimple`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvols`
- `nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback`
- `nixos-install-tools.tests.nixos-tests.clevisBcachefs`
- `nixos-install-tools.tests.nixos-tests.clevisLuksFallback`
- `nixos-install-tools.tests.nixos-tests.clevisLuks`
- `nixos-install-tools.tests.nixos-tests.clevisZfsFallback`
- `nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback`
- `nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset`
- `nixos-install-tools.tests.nixos-tests.clevisZfs`
- `nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile`
- `nixos-install-tools.tests.nixos-tests.fullDiskEncryption`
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
- `nixos-install-tools.tests.nixos-tests.switchToFlake`
- `nixos-install-tools.tests.nixos-tests.swraid`
- `nixos-install-tools.tests.nixos-tests.zfsroot`
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-linux`

✅ → ✅ · 7 packages
- `nixos-install-tools.tests.nixos-install-help`
- `nixos-install-tools.tests.nixos-tests.fullDiskEncryption`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrub`
- `nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot`
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-darwin`

No changes.
