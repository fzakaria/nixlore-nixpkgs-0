From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chipsec: 1.10.6 -> 1.13.17
Date: Tue, 02 Dec 2025 06:43:32 +0000
Message-ID: <466376.r3528431003@nixpkgs.nixlore.dev>
In-Reply-To: <466376@nixpkgs.nixlore.dev>
References: <466376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466376#pullrequestreview-3528431003
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466376`
Commit: [`9f87a59b4cc495c2e37e6b16ca2d9eaf0ca049a6`](https://github.com/NixOS/nixpkgs/commit/9f87a59b4cc495c2e37e6b16ca2d9eaf0ca049a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f87a59b4cc495c2e37e6b16ca2d9eaf0ca049a6..pull/466376/head))
Merge: [`dcb7ec593217d0ecf61bfd804ea6be5b3144b2bb`](https://github.com/NixOS/nixpkgs/commit/dcb7ec593217d0ecf61bfd804ea6be5b3144b2bb)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19849593514

---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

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
- linuxKernel.packages.linux_6_17.chipsec
- linuxKernel.packages.linux_6_17.chipsec.dist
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
- linuxPackages_latest.chipsec
- linuxPackages_latest.chipsec.dist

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

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
