From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] bcachefs-tools: 1.39.6 -> 1.39.7
Date: Thu, 22 Oct 2026 21:58:13 +0000
Message-ID: <574176.c6352216600@nixpkgs.nixlore.dev>
In-Reply-To: <574176@nixpkgs.nixlore.dev>
References: <574176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574176#issuecomment-6352216600
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574176 --additional-package bcachefs-tools.passthru.tests`
Commit: `7995db329298fdd770b5eb37fd42751e54c87dc2`

---
### `x86_64-linux`

  ✅ 4 tests built:

- bcachefs-tools.passthru.tests.smoke-test
- bcachefs-tools.passthru.tests.bcachefsMulti
- bcachefs-tools.passthru.tests.bcachefsEncrypted
- bcachefs-tools.passthru.tests.bcachefsSimple

  ✅ 12 packages built:

- bcachefs-tools
- linuxPackages_latest.bcachefs
- linuxPackages_xanmod.bcachefs (linuxKernel.packages.linux_xanmod.bcachefs)
- linuxPackages.bcachefs (linuxKernel.packages.linux_6_18.bcachefs)
- linuxPackages_zen.bcachefs (linuxKernel.packages.linux_zen.bcachefs)
- linuxKernel.packages.linux_7_2.bcachefs
- linuxPackages_xanmod_stable.bcachefs (linuxKernel.packages.linux_xanmod_stable.bcachefs, linuxKernel.packages.linux_xanmod_latest.bcachefs, linuxPackages_xanmod_latest.bcachefs)
- gparted-full
- kdePackages.partitionmanager
- kdePackages.kpmcore
- calamares-nixos
- calamares
