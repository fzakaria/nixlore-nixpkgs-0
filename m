From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] treewide: remove `optional cond [...]`
Date: Wed, 09 Sep 2026 21:10:43 +0000
Message-ID: <561462.c5608801039@nixpkgs.nixlore.dev>
In-Reply-To: <561462@nixpkgs.nixlore.dev>
References: <561462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561462#issuecomment-5608801039
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 09ae1c3517b71500082b5fd39d02afb6c9ebfb45 → 3a533eb2bcbc2a05fb67a7c4a0dc00cd39a9f0a8

Expand this for a reproducible command.
```sh
npb --base 09ae1c3517b71500082b5fd39d02afb6c9ebfb45 --head 09ae1c3517b71500082b5fd39d02afb6c9ebfb45 --patch 09ae1c3517b71500082b5fd39d02afb6c9ebfbn
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 37 packages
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

✅ → ✅ · 6 packages
- `nixos-install-tools.tests.nixos-install-help`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrub`
- `nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot`
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-darwin`

No changes.
