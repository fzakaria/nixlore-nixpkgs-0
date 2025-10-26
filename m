From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 7.2.2 -> 7.2.4
Date: Sun, 26 Oct 2025 21:15:38 +0000
Message-ID: <454467.r3381443614@nixpkgs.nixlore.dev>
In-Reply-To: <454467@nixpkgs.nixlore.dev>
References: <454467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454467#pullrequestreview-3381443614
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Failures does not seem unexpected. `virtualboxKvm` is now failing but upstream did not update the patch yet.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454467`
Commit: `8d4def53f8b47ff199311650590e5aa34e99a3f5`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_16.virtualbox
- linuxKernel.packages.linux_6_16.virtualboxGuestAdditions

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- virtualboxKvm

  :white_check_mark: 29 packages built:

- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_12.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12.virtualboxGuestAdditions)
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_12_hardened.virtualbox)
- linuxKernel.packages.linux_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12_hardened.virtualboxGuestAdditions)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_17.virtualbox)
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_6_17.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_lqx.virtualboxGuestAdditions (linuxKernel.packages.linux_lqx.virtualboxGuestAdditions)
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
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc

---

Error logs: `x86_64-linux`

virtualboxKvm
<pre>Hunk #4 succeeded at 700 (offset -351 lines).
Hunk #5 succeeded at 832 (offset -351 lines).
Hunk #6 succeeded at 1194 (offset -351 lines).
1 out of 6 hunks FAILED -- saving rejects to file src/VBox/VMM/VMMR3/APIC.cpp.rej
patching file src/VBox/VMM/VMMR3/EM.cpp
patching file src/VBox/VMM/VMMR3/GIMHv.cpp
patching file src/VBox/VMM/VMMR3/NEMR3Native-linux.cpp
patching file src/VBox/VMM/VMMR3/NEMR3NativeTemplate-linux.cpp.h
patching file src/VBox/VMM/VMMR3/PDMDevMiscHlp.cpp
patching file src/VBox/VMM/VMMR3/PGMPhys.cpp
patching file src/VBox/VMM/VMMR3/VMM.cpp
patching file src/VBox/VMM/VMMR3/target-x86/CPUMR3-x86.cpp
patching file src/VBox/VMM/VMMR3/target-x86/CPUMR3CpuId-x86.cpp
patching file src/VBox/VMM/include/GIMHvInternal.h
patching file src/VBox/VMM/include/NEMInternal.h
Hunk #4 succeeded at 475 (offset 8 lines).
Hunk #5 succeeded at 490 (offset 8 lines).
Hunk #6 succeeded at 917 (offset 37 lines).
patching file src/VBox/VMM/VMMAll/GIMAllHvOnKvm.cpp
patching file src/VBox/VMM/VMMR3/GIMHvOnKvm.cpp</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
