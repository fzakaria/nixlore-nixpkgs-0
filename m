From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coccinelle: migrate to by-name, modernize derivation
Date: Wed, 12 Aug 2026 20:42:24 +0000
Message-ID: <552032.c5272567602@nixpkgs.nixlore.dev>
In-Reply-To: <552032@nixpkgs.nixlore.dev>
References: <552032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552032#issuecomment-5272567602
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`2eb39ed`](https://github.com/Defelo/nixpkgs-review-gha/commit/2eb39ede13ae3cbb7e537088d8225e11ff156695))

Command: `nixpkgs-review pr 552032`
Commit: [`42319ee64f8767c5ba1c9e0224531c93a280cfd2`](https://github.com/NixOS/nixpkgs/commit/42319ee64f8767c5ba1c9e0224531c93a280cfd2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42319ee64f8767c5ba1c9e0224531c93a280cfd2..pull/552032/head))
Merge: [`4144e7b5462aa5dbafb77a54f473169c504c0fcf`](https://github.com/NixOS/nixpkgs/commit/4144e7b5462aa5dbafb77a54f473169c504c0fcf)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/31637427996/attempts/2

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- coccinelle
- cvehound
- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_latest.drbd (linuxKernel.packages.linux_7_1.drbd)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- coccinelle
- cvehound
- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_latest.drbd (linuxKernel.packages.linux_7_1.drbd)
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- coccinelle
- cvehound
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches
