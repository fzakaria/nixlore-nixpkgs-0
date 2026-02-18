From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install-tools: handle spaces in mount paths
Date: Wed, 18 Feb 2026 14:48:05 +0000
Message-ID: <491739.c3921254049@nixpkgs.nixlore.dev>
In-Reply-To: <491739@nixpkgs.nixlore.dev>
References: <491739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491739#issuecomment-3921254049
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test status, all on x86_64-linux.

:white_check_mark: Successfully built (28/40)

- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`
- `nixos-install-tools.passthru.tests.nixos-tests.bcache`
- `nixos-install-tools.passthru.tests.nixos-tests.bcachefsEncrypted`
- `nixos-install-tools.passthru.tests.nixos-tests.bcachefsMulti`
- `nixos-install-tools.passthru.tests.nixos-tests.bcachefsSimple`
- `nixos-install-tools.passthru.tests.nixos-tests.btrfsSimple`
- `nixos-install-tools.passthru.tests.nixos-tests.btrfsSubvolDefault`
- `nixos-install-tools.passthru.tests.nixos-tests.btrfsSubvolEscape`
- `nixos-install-tools.passthru.tests.nixos-tests.btrfsSubvols`
- `nixos-install-tools.passthru.tests.nixos-tests.encryptedFSWithKeyfile`
- `nixos-install-tools.passthru.tests.nixos-tests.luksroot`
- `nixos-install-tools.passthru.tests.nixos-tests.luksroot-format1`
- `nixos-install-tools.passthru.tests.nixos-tests.luksroot-format2`
- `nixos-install-tools.passthru.tests.nixos-tests.lvm`
- `nixos-install-tools.passthru.tests.nixos-tests.separateBoot`
- `nixos-install-tools.passthru.tests.nixos-tests.separateBootFat`
- `nixos-install-tools.passthru.tests.nixos-tests.separateBootZfs`
- `nixos-install-tools.passthru.tests.nixos-tests.simple`
- `nixos-install-tools.passthru.tests.nixos-tests.simpleLabels`
- `nixos-install-tools.passthru.tests.nixos-tests.simpleProvided`
- `nixos-install-tools.passthru.tests.nixos-tests.simpleSpecialised`
- `nixos-install-tools.passthru.tests.nixos-tests.simpleUefiGrub`
- `nixos-install-tools.passthru.tests.nixos-tests.simpleUefiGrubSpecialisation`
- `nixos-install-tools.passthru.tests.nixos-tests.simpleUefiSystemdBoot`
- `nixos-install-tools.passthru.tests.nixos-tests.switchToFlake`
- `nixos-install-tools.passthru.tests.nixos-tests.swraid`
- `nixos-install-tools.passthru.tests.nixos-tests.zfsroot`

:stop_sign: Already failing before my changes (12/40)

- `nixos-install-tools.passthru.tests.nixos-install-help` (see #491791 and #492030)
- `nixos-install-tools.passthru.tests.nixos-tests.clevis*` (see #491314):

- `clevisBcachefs`
- `clevisBcachefsFallback`
- `clevisLuks`
- `clevisLuksFallback`
- `clevisZfs`
- `clevisZfsFallback`
- `clevisZfsParentDataset`
- `clevisZfsParentDatasetFallback`
- `nixos-install-tools.passthru.tests.nixos-tests.fullDiskEncryption` (see #492611)
- `nixos-install-tools.passthru.tests.nixos-tests.switch*` (see #492510):
- `switchFromByAttrToFlake`
- `switchToByAttr`
