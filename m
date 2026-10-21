From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] virtualbox: 7.2.20 -> 7.2.22
Date: Wed, 21 Oct 2026 19:32:49 +0000
Message-ID: <576871.c6324759409@nixpkgs.nixlore.dev>
In-Reply-To: <576871@nixpkgs.nixlore.dev>
References: <576871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576871#issuecomment-6324759409
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576871 --additional-package virtualbox.passthru.tests`
Commit: `082d92d9d0427ada07e87a2f6c21b975090e5f35`

---
### `x86_64-linux`

  ✅ 6 tests built:

- virtualbox.passthru.tests.net-hostonlyif
- virtualbox.passthru.tests.headless
- virtualbox.passthru.tests.host-usb-permissions
- virtualbox.passthru.tests.simple-cli
- virtualbox.passthru.tests.simple-gui
- virtualbox.passthru.tests.systemd-detect-virt

  ✅ 28 packages built:

- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_6_12.virtualbox
- linuxKernel.packages.linux_6_12.virtualboxGuestAdditions
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_6.virtualbox
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_18.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxKernel.packages.linux_7_2.virtualbox
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_7_3.virtualbox)
- linuxKernel.packages.linux_7_2.virtualboxGuestAdditions
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_7_3.virtualboxGuestAdditions)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- virtualbox
- virtualboxExtpack
- virtualboxHardened
- virtualboxHeadless
- virtualboxKvm
- virtualboxWithExtpack
