From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerrit_3_15: init at 3.15.0
Date: Tue, 17 Nov 2026 20:44:19 +0000
Message-ID: <587999.c6960483103@nixpkgs.nixlore.dev>
In-Reply-To: <587999@nixpkgs.nixlore.dev>
References: <587999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587999#issuecomment-6960483103
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 587999 -a gerrit_3_14 --tests`
Commit: [`05b7a78a936ab837464540752f26de5219354689`](https://github.com/NixOS/nixpkgs/commit/05b7a78a936ab837464540752f26de5219354689) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05b7a78a936ab837464540752f26de5219354689..pull/587999/head))
Merge: [`6a37c76ba69287d3deb4bda304ec1e3f8f34d6f8`](https://github.com/NixOS/nixpkgs/commit/6a37c76ba69287d3deb4bda304ec1e3f8f34d6f8)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/44170743683/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/2vxiwmmk8yl7054bvqnsqz6z3m9y95z9-gerrit-3.14.6 \
  /nix/store/j8szx3m3av1af3b1pi9hggy4w2jx482s-gerrit-3.15.0 \
  /nix/store/yj9bw750kxsdjg744bk7cppryyj2l3da-vm-test-run-gerrit \
  /nix/store/z4z946m6xbfgzc5fn3zd78l3fhaqa1mx-vm-test-run-gerrit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/p2y6k4gnn5zm685flphj74724x5sv0vk-gerrit-3.15.0 \
  /nix/store/qqczav7ml23qmicq1bw710zzaprkrx7m-gerrit-3.14.6 \
  /nix/store/ayvn6bvjn693ijl030s0iax6n9x0i1d0-vm-test-run-gerrit
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/95iaaviplxr0nx1v728fd3f96igb0fpx-gerrit-3.15.0 \
  /nix/store/6dbb53s4mm98xq5zsi1yavp30bbz4wqw-gerrit-3.14.6
```
---
### `x86_64-linux`
:fast_forward: 3 packages marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedRcKernel
- nixos-install-tools.tests.nixos-tests.switchFromByAttrToFlake
- nixos-install-tools.tests.nixos-tests.switchToByAttr
:fast_forward: 44 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.bcache
- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedLatestKernel
- nixos-install-tools.tests.nixos-tests.bcachefsEncrypted
- nixos-install-tools.tests.nixos-tests.bcachefsMulti
- nixos-install-tools.tests.nixos-tests.bcachefsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape
- nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault
- nixos-install-tools.tests.nixos-tests.btrfsSubvols
- nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback
- nixos-install-tools.tests.nixos-tests.clevisBcachefs
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpassFallback
- nixos-install-tools.tests.nixos-tests.clevisLuks
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpass
- nixos-install-tools.tests.nixos-tests.clevisZfs
- nixos-install-tools.tests.nixos-tests.clevisLuksFallback
- nixos-install-tools.tests.nixos-tests.clevisZfsFallback
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset
- nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.luksroot
- nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios
- nixos-install-tools.tests.nixos-tests.luksroot-format1
- nixos-install-tools.tests.nixos-tests.luksroot-format2
- nixos-install-tools.tests.nixos-tests.lvm
- nixos-install-tools.tests.nixos-tests.separateBoot
- nixos-install-tools.tests.nixos-tests.separateBootFat
- nixos-install-tools.tests.nixos-tests.simpleLabels
- nixos-install-tools.tests.nixos-tests.simple
- nixos-install-tools.tests.nixos-tests.separateBootZfs
- nixos-install-tools.tests.nixos-tests.simpleProvided
- nixos-install-tools.tests.nixos-tests.simpleSpecialised
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.stratisRoot
- nixos-install-tools.tests.nixos-tests.switchToFlake
- nixos-install-tools.tests.nixos-tests.swraid
- nixos-install-tools.tests.nixos-tests.zfsroot
- tests.nixos-functions.nixos-test
:white_check_mark: 2 tests built:

- gerrit.tests.gerrit (gerrit_3_15.tests.gerrit)
- gerrit_3_14.tests.gerrit
:white_check_mark: 2 packages built:

- gerrit (gerrit_3_15)
- gerrit_3_14

---
### `aarch64-linux`
:fast_forward: 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.stratisRoot
:fast_forward: 8 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- tests.nixos-functions.nixos-test
:white_check_mark: 1 test built:

- gerrit_3_14.tests.gerrit
:white_check_mark: 2 packages built:

- gerrit (gerrit_3_15)
- gerrit_3_14
:grey_question: 1 package not supported on this runner:

- gerrit.tests.gerrit (gerrit_3_15.tests.gerrit)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- gerrit (gerrit_3_15)
- gerrit_3_14
:grey_question: 2 packages not supported on this runner:

- gerrit.tests.gerrit (gerrit_3_15.tests.gerrit)
- gerrit_3_14.tests.gerrit
