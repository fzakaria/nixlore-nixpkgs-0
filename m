From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.drbd: 9.2.12 -> 9.2.14
Date: Mon, 01 Sep 2025 13:40:50 +0000
Message-ID: <436173.c3242429412@nixpkgs.nixlore.dev>
In-Reply-To: <436173@nixpkgs.nixlore.dev>
References: <436173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436173#issuecomment-3242429412
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436173`
Commit: [`a91dd2c5c6228def2505c3274fc1f65545e8d523`](https://github.com/NixOS/nixpkgs/commit/a91dd2c5c6228def2505c3274fc1f65545e8d523) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a91dd2c5c6228def2505c3274fc1f65545e8d523..pull/436173/head))
Merge: [`849fc33a1401ea7b9147dbff2a7151cd65fb6e39`](https://github.com/NixOS/nixpkgs/commit/849fc33a1401ea7b9147dbff2a7151cd65fb6e39)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17379029825

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_15.drbd
- linuxKernel.packages.linux_6_15_hardened.drbd
- linuxKernel.packages.linux_lqx.drbd
- linuxKernel.packages.linux_xanmod_latest.drbd
- linuxKernel.packages.linux_xanmod_stable.drbd
- linuxPackages_lqx.drbd
- linuxPackages_xanmod_latest.drbd
- linuxPackages_xanmod_stable.drbd

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_5_4.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages-libre.drbd (linuxKernel.packages.linux_libre.drbd)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_15.drbd
- linuxKernel.packages.linux_6_15_hardened.drbd

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_4.drbd

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages-libre.drbd (linuxKernel.packages.linux_libre.drbd)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
