From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeself: 2.4.5 -> 2.5.0
Date: Sun, 31 Aug 2025 11:19:29 +0000
Message-ID: <438276.c3240063247@nixpkgs.nixlore.dev>
In-Reply-To: <438276@nixpkgs.nixlore.dev>
References: <438276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438276#issuecomment-3240063247
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438276`

Logs: https://github.com/vlaci/nixpkgs-review-gha/actions/runs/17326133892

---
### `x86_64-linux`

  :white_check_mark: 43 packages built:

- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_12.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12.virtualboxGuestAdditions)
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_12_hardened.virtualbox)
- linuxKernel.packages.linux_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_15.virtualbox
- linuxKernel.packages.linux_6_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_15_hardened.virtualbox
- linuxKernel.packages.linux_6_15_hardened.virtualboxGuestAdditions
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_16.virtualbox)
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_6_16.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages_latest-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_libre.virtualboxGuestAdditions)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_lqx.virtualboxGuestAdditions (linuxKernel.packages.linux_lqx.virtualboxGuestAdditions)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- makeself
- veracrypt
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxKvm
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12.virtualboxGuestAdditions)
- linuxKernel.packages.linux_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_15_hardened.virtualboxGuestAdditions
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_6_16.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_latest-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions)
- linuxPackages-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_libre.virtualboxGuestAdditions)
- makeself
- veracrypt

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
<pre>=== Building 'vboxsf' module ===
make[1]: Entering directory '/build/src/vboxguest-7.1.12_NixOS/vboxsf'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/cii83y1f2mpr0446sp4zl7maw4yi63ip-linux-5.10.241-dev/lib/modules/5.10.241/build M=/build/src/vboxguest-7.1.12_NixOS/vboxsf SRCROOT=/build/src/vboxguest-7.1.12_NixOS/vboxsf -j4 modules
  CC [M]  /build/src/vboxguest-7.1.12_NixOS/vboxsf/vfsmod.o
  CC [M]  /build/src/vboxguest-7.1.12_NixOS/vboxsf/dirops.o
  CC [M]  /build/src/vboxguest-7.1.12_NixOS/vboxsf/lnkops.o
  CC [M]  /build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.o
/build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.c: In function 'vbsf_lock_user_pages_failed_check_kernel':
/build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.c:1452:24: error: 'TASK_SIZE_MAX' undeclared (first use in this function); did you mean 'TASK_SIZE_32'?
 1452 |         && uPtrFrom >= TASK_SIZE_MAX)
      |                        ^~~~~~~~~~~~~
      |                        TASK_SIZE_32
/build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.c:1452:24: note: each undeclared identifier is reported only once for each function it appears in
make[4]: *** [/nix/store/cii83y1f2mpr0446sp4zl7maw4yi63ip-linux-5.10.241-dev/lib/modules/5.10.241/source/scripts/Makefile.build:286: /build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/cii83y1f2mpr0446sp4zl7maw4yi63ip-linux-5.10.241-dev/lib/modules/5.10.241/source/Makefile:1851: /build/src/vboxguest-7.1.12_NixOS/vboxsf] Error 2
make[2]: *** [/nix/store/cii83y1f2mpr0446sp4zl7maw4yi63ip-linux-5.10.241-dev/lib/modules/5.10.241/source/Makefile:192: __sub-make] Error 2
make[1]: *** [/build/src/vboxguest-7.1.12_NixOS/vboxsf/Makefile-footer.gmk:146: vboxsf] Error 2
make[1]: Leaving directory '/build/src/vboxguest-7.1.12_NixOS/vboxsf'
make: *** [Makefile:58: vboxsf] Error 1</pre>

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- makeself

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- makeself
