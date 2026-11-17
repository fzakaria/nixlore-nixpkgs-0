From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmm_clock: fix build with Linux 6.16 and newer
Date: Tue, 17 Nov 2026 11:25:56 +0000
Message-ID: <588362.c6946699327@nixpkgs.nixlore.dev>
In-Reply-To: <588362@nixpkgs.nixlore.dev>
References: <588362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588362#issuecomment-6946699327
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 588362`
Commit: [`8ea8990f58d4729b05a3b99013e373904e17a977`](https://github.com/NixOS/nixpkgs/commit/8ea8990f58d4729b05a3b99013e373904e17a977) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ea8990f58d4729b05a3b99013e373904e17a977..pull/588362/head))
Merge: [`2dc2dc17c912da8a95dc37cfd6ba5227fb89fed5`](https://github.com/NixOS/nixpkgs/commit/2dc2dc17c912da8a95dc37cfd6ba5227fb89fed5)

Triggered by @LorenzBischof (1837725)
Logs: https://github.com/LorenzBischof/nixpkgs-review-gha/actions/runs/44073562217/attempts/1

---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- linuxPackages.vmm_clock (linuxKernel.packages.linux_6_18.vmm_clock)
- linuxPackages_xanmod.vmm_clock (linuxKernel.packages.linux_xanmod.vmm_clock)
- linuxPackages_latest.vmm_clock (linuxKernel.packages.linux_7_3.vmm_clock)
- linuxPackages_xanmod_latest.vmm_clock (linuxKernel.packages.linux_xanmod_latest.vmm_clock, linuxPackages_xanmod_stable.vmm_clock)
- linuxPackages_zen.vmm_clock (linuxKernel.packages.linux_zen.vmm_clock)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
