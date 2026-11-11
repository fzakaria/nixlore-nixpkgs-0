From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvtop: 3.3.2 -> 3.4.0, merge nvtopPackages into a single package
Date: Wed, 11 Nov 2026 04:06:56 +0000
Message-ID: <586196.c6786717903@nixpkgs.nixlore.dev>
In-Reply-To: <586196@nixpkgs.nixlore.dev>
References: <586196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586196#issuecomment-6786717903
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586196 --tests`
Commit: [`4999a7fe9e0eb305a3f0e6a2fda7467580971c6b`](https://github.com/NixOS/nixpkgs/commit/4999a7fe9e0eb305a3f0e6a2fda7467580971c6b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4999a7fe9e0eb305a3f0e6a2fda7467580971c6b..pull/586196/head))
Merge: [`6e208d715fc37dd92ef7ee9a6303a1ea490e5043`](https://github.com/NixOS/nixpkgs/commit/6e208d715fc37dd92ef7ee9a6303a1ea490e5043)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/42955700102/attempts/1

---
### `x86_64-linux`
:fast_forward: 3 packages marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedRcKernel
- nixos-install-tools.tests.nixos-tests.switchFromByAttrToFlake
- nixos-install-tools.tests.nixos-tests.switchToByAttr
:fast_forward: 11 packages present in ofBorgs evaluation, but not found in the checkout:

- nvtopPackages.amd
- nvtopPackages.enflame
- nvtopPackages.full
- nvtopPackages.intel
- nvtopPackages.metax
- nvtopPackages.msm
- nvtopPackages.nvidia
- nvtopPackages.panfrost
- nvtopPackages.panthor
- nvtopPackages.rockchip
- nvtopPackages.v3d
:fast_forward: 44 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.bcachefsEncrypted
- nixos-install-tools.tests.nixos-tests.bcache
- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedLatestKernel
- nixos-install-tools.tests.nixos-tests.bcachefsMulti
- nixos-install-tools.tests.nixos-tests.bcachefsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSubvols
- nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape
- nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault
- nixos-install-tools.tests.nixos-tests.clevisBcachefs
- nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback
- nixos-install-tools.tests.nixos-tests.clevisLuks
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpassFallback
- nixos-install-tools.tests.nixos-tests.clevisLuksFallback
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpass
- nixos-install-tools.tests.nixos-tests.clevisZfsFallback
- nixos-install-tools.tests.nixos-tests.clevisZfs
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback
- nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios
- nixos-install-tools.tests.nixos-tests.luksroot-format1
- nixos-install-tools.tests.nixos-tests.luksroot
- nixos-install-tools.tests.nixos-tests.luksroot-format2
- nixos-install-tools.tests.nixos-tests.lvm
- nixos-install-tools.tests.nixos-tests.separateBoot
- nixos-install-tools.tests.nixos-tests.separateBootFat
- nixos-install-tools.tests.nixos-tests.separateBootZfs
- nixos-install-tools.tests.nixos-tests.simpleLabels
- nixos-install-tools.tests.nixos-tests.simple
- nixos-install-tools.tests.nixos-tests.simpleProvided
- nixos-install-tools.tests.nixos-tests.simpleSpecialised
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.switchToFlake
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.stratisRoot
- nixos-install-tools.tests.nixos-tests.swraid
- tests.nixos-functions.nixos-test
- nixos-install-tools.tests.nixos-tests.zfsroot
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 2 packages built:

- nixpkgs-manual
- nvtop

---
### `aarch64-linux`
:fast_forward: 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.stratisRoot
:fast_forward: 11 packages present in ofBorgs evaluation, but not found in the checkout:

- nvtopPackages.amd
- nvtopPackages.enflame
- nvtopPackages.full
- nvtopPackages.intel
- nvtopPackages.metax
- nvtopPackages.msm
- nvtopPackages.nvidia
- nvtopPackages.panfrost
- nvtopPackages.panthor
- nvtopPackages.rockchip
- nvtopPackages.v3d
:fast_forward: 8 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- tests.nixos-functions.nixos-test
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 2 packages built:

- nvtop
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- nvtopPackages.apple
- nvtopPackages.full
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 2 packages built:

- nixpkgs-manual
- nvtop
