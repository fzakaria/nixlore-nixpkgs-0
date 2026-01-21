From: "staslyakhov" <staslyakhov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Migrate chipsec to pkgs/by-name and update to 1.13.19
Date: Wed, 21 Jan 2026 16:54:47 +0000
Message-ID: <482343.c3779649216@nixpkgs.nixlore.dev>
In-Reply-To: <482343@nixpkgs.nixlore.dev>
References: <482343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482343#issuecomment-3779649216
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482343`
Commit: [`db922aa40b70388a7e5fbb7092e759cc91a0350a`](https://github.com/NixOS/nixpkgs/commit/db922aa40b70388a7e5fbb7092e759cc91a0350a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db922aa40b70388a7e5fbb7092e759cc91a0350a..pull/482343/head))
Merge: [`03cd1a03237a2040160b47a486bf498f23717884`](https://github.com/NixOS/nixpkgs/commit/03cd1a03237a2040160b47a486bf498f23717884)

Logs: https://github.com/staslyakhov/nixpkgs-review-gha/actions/runs/21217867518

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- chipsec
- chipsec.dist
- linuxKernel.packages.linux_5_10.chipsec
- linuxKernel.packages.linux_5_10.chipsec.dist
- linuxKernel.packages.linux_5_15.chipsec
- linuxKernel.packages.linux_5_15.chipsec.dist
- linuxKernel.packages.linux_6_1.chipsec
- linuxKernel.packages.linux_6_1.chipsec.dist
- linuxPackages.chipsec (linuxKernel.packages.linux_6_12.chipsec)
- linuxPackages.chipsec.dist (linuxKernel.packages.linux_6_12.chipsec.dist)
- linuxKernel.packages.linux_hardened.chipsec (linuxKernel.packages.linux_6_12_hardened.chipsec)
- linuxKernel.packages.linux_hardened.chipsec.dist (linuxKernel.packages.linux_6_12_hardened.chipsec.dist)
- linuxPackages_latest.chipsec (linuxKernel.packages.linux_6_18.chipsec)
- linuxPackages_latest.chipsec.dist (linuxKernel.packages.linux_6_18.chipsec.dist)
- linuxKernel.packages.linux_6_6.chipsec
- linuxKernel.packages.linux_6_6.chipsec.dist
- linuxPackages_lqx.chipsec (linuxKernel.packages.linux_lqx.chipsec)
- linuxPackages_lqx.chipsec.dist (linuxKernel.packages.linux_lqx.chipsec.dist)
- linuxPackages_xanmod.chipsec (linuxKernel.packages.linux_xanmod.chipsec)
- linuxPackages_xanmod.chipsec.dist (linuxKernel.packages.linux_xanmod.chipsec.dist)
- linuxPackages_xanmod_latest.chipsec (linuxKernel.packages.linux_xanmod_latest.chipsec, linuxPackages_xanmod_stable.chipsec)
- linuxPackages_xanmod_latest.chipsec.dist (linuxKernel.packages.linux_xanmod_latest.chipsec.dist, linuxPackages_xanmod_stable.chipsec.dist)
- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxPackages_zen.chipsec.dist (linuxKernel.packages.linux_zen.chipsec.dist)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- chipsec
- chipsec.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- chipsec
- chipsec.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- chipsec
- chipsec.dist
