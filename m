From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatop: 3.1 -> 3.2.2 and fix build
Date: Fri, 07 Nov 2025 22:05:07 +0000
Message-ID: <459364.c3505165106@nixpkgs.nixlore.dev>
In-Reply-To: <459364@nixpkgs.nixlore.dev>
References: <459364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459364#issuecomment-3505165106
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I resolved the comments and switched to a patch for the Makefile. It does seem a lot more stable.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459364 --additional-package nixosTests.allDrivers.atop`
Commit: `a10d60826423c098b1774b7a77c696b1b9a05bab`

---
### `x86_64-linux`

  :white_check_mark: 6 tests built:

- nixosTests.allDrivers.atop.atopgpu
- nixosTests.allDrivers.atop.defaults
- nixosTests.allDrivers.atop.everything
- nixosTests.allDrivers.atop.justThePackage
- nixosTests.allDrivers.atop.minimal
- nixosTests.allDrivers.atop.netatop

  :white_check_mark: 11 packages built:

- linuxKernel.packages.linux_5_10.netatop
- linuxKernel.packages.linux_5_15.netatop
- linuxKernel.packages.linux_6_1.netatop
- linuxPackages.netatop (linuxKernel.packages.linux_6_12.netatop)
- linuxKernel.packages.linux_hardened.netatop (linuxKernel.packages.linux_6_12_hardened.netatop)
- linuxPackages_latest.netatop (linuxKernel.packages.linux_6_17.netatop)
- linuxKernel.packages.linux_6_6.netatop
- linuxPackages_lqx.netatop (linuxKernel.packages.linux_lqx.netatop)
- linuxPackages_xanmod.netatop (linuxKernel.packages.linux_xanmod.netatop)
- linuxPackages_xanmod_latest.netatop (linuxKernel.packages.linux_xanmod_latest.netatop, linuxPackages_xanmod_stable.netatop)
- linuxPackages_zen.netatop (linuxKernel.packages.linux_zen.netatop)
