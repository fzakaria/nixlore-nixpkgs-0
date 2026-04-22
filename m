From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtualbox: 7.2.6 -> 7.2.8
Date: Wed, 22 Apr 2026 03:20:17 +0000
Message-ID: <512148.c4293296863@nixpkgs.nixlore.dev>
In-Reply-To: <512148@nixpkgs.nixlore.dev>
References: <512148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512148#issuecomment-4293296863
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512148`
Commit: [`302e4ca9c4a4bc099abe1202424bbe81240205ab`](https://github.com/NixOS/nixpkgs/commit/302e4ca9c4a4bc099abe1202424bbe81240205ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/302e4ca9c4a4bc099abe1202424bbe81240205ab..pull/512148/head))
Merge: [`3cacc5455c49e14b1195a30842c8af840f4eebc7`](https://github.com/NixOS/nixpkgs/commit/3cacc5455c49e14b1195a30842c8af840f4eebc7)

Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/24750896994

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 32 packages built:

- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_12.virtualbox
- linuxKernel.packages.linux_6_12.virtualboxGuestAdditions
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_18.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_19.virtualbox
- linuxKernel.packages.linux_6_19.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_7_0.virtualbox)
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_7_0.virtualboxGuestAdditions)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- virtualbox
- virtualbox.modsrc
- virtualboxExtpack
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxKvm
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_12.virtualboxGuestAdditions
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_18.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_19.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_7_0.virtualboxGuestAdditions)

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
<pre>=== Building &#x27;vboxsf&#x27; module ===
make[1]: Entering directory &#x27;/build/src/vboxguest-7.2.8_NixOS/vboxsf&#x27;
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/45nj4c6ahs4g2ww3047v1gw2gv2lhihm-linux-5.10.253-dev/lib/modules/5.10.253/build M=/build/src/vboxguest-7.2.8_NixOS/vboxsf SRCROOT=/build/src/vboxguest-7.2.8_NixOS/vboxsf -j4 modules
  CC [M]  /build/src/vboxguest-7.2.8_NixOS/vboxsf/vfsmod.o
  CC [M]  /build/src/vboxguest-7.2.8_NixOS/vboxsf/dirops.o
  CC [M]  /build/src/vboxguest-7.2.8_NixOS/vboxsf/lnkops.o
  CC [M]  /build/src/vboxguest-7.2.8_NixOS/vboxsf/regops.o
/build/src/vboxguest-7.2.8_NixOS/vboxsf/regops.c: In function &#x27;vbsf_lock_user_pages_failed_check_kernel&#x27;:
/build/src/vboxguest-7.2.8_NixOS/vboxsf/regops.c:1452:24: error: &#x27;TASK_SIZE_MAX&#x27; undeclared (first use in this function); did you mean &#x27;TASK_SIZE_32&#x27;?
 1452 |         &amp;&amp; uPtrFrom &gt;= TASK_SIZE_MAX)
      |                        ^~~~~~~~~~~~~
      |                        TASK_SIZE_32
/build/src/vboxguest-7.2.8_NixOS/vboxsf/regops.c:1452:24: note: each undeclared identifier is reported only once for each function it appears in
make[4]: *** [/nix/store/45nj4c6ahs4g2ww3047v1gw2gv2lhihm-linux-5.10.253-dev/lib/modules/5.10.253/source/scripts/Makefile.build:286: /build/src/vboxguest-7.2.8_NixOS/vboxsf/regops.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/45nj4c6ahs4g2ww3047v1gw2gv2lhihm-linux-5.10.253-dev/lib/modules/5.10.253/source/Makefile:1853: /build/src/vboxguest-7.2.8_NixOS/vboxsf] Error 2
make[2]: *** [/nix/store/45nj4c6ahs4g2ww3047v1gw2gv2lhihm-linux-5.10.253-dev/lib/modules/5.10.253/source/Makefile:192: __sub-make] Error 2
make[1]: *** [/build/src/vboxguest-7.2.8_NixOS/vboxsf/Makefile-footer.gmk:146: vboxsf] Error 2
make[1]: Leaving directory &#x27;/build/src/vboxguest-7.2.8_NixOS/vboxsf&#x27;
make: *** [Makefile:60: vboxsf] Error 1</pre>
