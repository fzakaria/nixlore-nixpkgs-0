From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] batman-adv: 2026.0 -> 2026.1
Date: Thu, 09 Apr 2026 14:56:04 +0000
Message-ID: <508128.c4215214647@nixpkgs.nixlore.dev>
In-Reply-To: <508128@nixpkgs.nixlore.dev>
References: <508128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508128#issuecomment-4215214647
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508128 --additional-package nixosTests.systemd-networkd-batadv`
Commit: `3557c2c20b8e97a2c052de18cddd93ccd8141201`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.systemd-networkd-batadv

  :white_check_mark: 13 packages built:

- alfred
- batctl
- linuxKernel.packages.linux_5_10.batman_adv
- linuxKernel.packages.linux_5_15.batman_adv
- linuxKernel.packages.linux_6_1.batman_adv
- linuxPackages.batman_adv (linuxKernel.packages.linux_6_12.batman_adv)
- linuxKernel.packages.linux_hardened.batman_adv (linuxKernel.packages.linux_6_12_hardened.batman_adv)
- linuxKernel.packages.linux_6_18.batman_adv
- linuxPackages_latest.batman_adv (linuxKernel.packages.linux_6_19.batman_adv)
- linuxKernel.packages.linux_6_6.batman_adv
- linuxPackages_xanmod.batman_adv (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod_latest.batman_adv (linuxKernel.packages.linux_xanmod_latest.batman_adv, linuxPackages_xanmod_stable.batman_adv)
- linuxPackages_zen.batman_adv (linuxKernel.packages.linux_zen.batman_adv)
