From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 0-unstable-2026-11-17 -> 0-unstable-2026-11-24
Date: Fri, 27 Nov 2026 15:40:16 +0000
Message-ID: <593602.c7222339941@nixpkgs.nixlore.dev>
In-Reply-To: <593602@nixpkgs.nixlore.dev>
References: <593602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593602#issuecomment-7222339941
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593602 --tests`
Commit: `158386cb3f6b9f92775ce835e33fc7d25c880694`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedRcKernel
- nixos-install-tools.tests.nixos-tests.switchToByAttr
- nixos-install-tools.tests.nixos-tests.switchFromByAttrToFlake

  ⏩ 44 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault
- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedLatestKernel
- nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile
- nixos-install-tools.tests.nixos-tests.bcachefsSimple
- nixos-install-tools.tests.nixos-tests.bcache
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.btrfsSubvols
- nixos-install-tools.tests.nixos-tests.bcachefsMulti
- nixos-install-tools.tests.nixos-tests.bcachefsEncrypted
- nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.btrfsSimple
- nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios
- nixos-install-tools.tests.nixos-tests.clevisBcachefs
- nixos-install-tools.tests.nixos-tests.clevisLuksFallback
- nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback
- nixos-install-tools.tests.nixos-tests.clevisLuks
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpass
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpassFallback
- nixos-install-tools.tests.nixos-tests.clevisZfs
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback
- nixos-install-tools.tests.nixos-tests.clevisZfsFallback
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset
- nixos-install-tools.tests.nixos-tests.separateBoot
- nixos-install-tools.tests.nixos-tests.luksroot
- nixos-install-tools.tests.nixos-tests.luksroot-format1
- nixos-install-tools.tests.nixos-tests.lvm
- nixos-install-tools.tests.nixos-tests.separateBootFat
- nixos-install-tools.tests.nixos-tests.separateBootZfs
- nixos-install-tools.tests.nixos-tests.simple
- nixos-install-tools.tests.nixos-tests.luksroot-format2
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleSpecialised
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.stratisRoot
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.simpleLabels
- nixos-install-tools.tests.nixos-tests.simpleProvided
- tests.nixos-functions.nixos-test
- nixos-install-tools.tests.nixos-tests.swraid
- nixos-install-tools.tests.nixos-tests.switchToFlake
- nixos-install-tools.tests.nixos-tests.zfsroot

  ✅ 1 test built:

- hydra.tests.hydra (hydra-queue-runner.tests.hydra, hydra-evaluator.tests.hydra, hydra-ad-hoc.tests.hydra, hydra-ws.tests.hydra)

  ✅ 6 packages built:

- hydra-ad-hoc
- hydra-ws
- hydra
- hydra-evaluator
- hydra-builder
- hydra-queue-runner

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.stratisRoot

  ⏩ 8 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- tests.nixos-functions.nixos-test
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot

  ✅ 1 test built:

- hydra.tests.hydra (hydra-ws.tests.hydra, hydra-ad-hoc.tests.hydra, hydra-queue-runner.tests.hydra, hydra-evaluator.tests.hydra)

  ✅ 6 packages built:

- hydra-ad-hoc
- hydra-evaluator
- hydra-builder
- hydra-ws
- hydra-queue-runner
- hydra

---
### `aarch64-darwin`

  ✅ 1 package built:

- hydra-builder
