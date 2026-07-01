From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] batman-adv: 2026.1 -> 2026.2
Date: Wed, 01 Jul 2026 08:40:59 +0000
Message-ID: <537253.c4852231174@nixpkgs.nixlore.dev>
In-Reply-To: <537253@nixpkgs.nixlore.dev>
References: <537253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537253#issuecomment-4852231174
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537253 --additional-package nixosTests.systemd-networkd-batadv`
Commit: `92979777d80a302eb77d6baddcae993b25dc0954`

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
- linuxKernel.packages.linux_6_12.batman_adv
- linuxPackages.batman_adv (linuxKernel.packages.linux_6_18.batman_adv)
- linuxKernel.packages.linux_6_6.batman_adv
- linuxKernel.packages.linux_7_0.batman_adv
- linuxPackages_latest.batman_adv (linuxKernel.packages.linux_7_1.batman_adv)
- linuxPackages_xanmod.batman_adv (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod_latest.batman_adv (linuxKernel.packages.linux_xanmod_latest.batman_adv, linuxPackages_xanmod_stable.batman_adv)
- linuxPackages_zen.batman_adv (linuxKernel.packages.linux_zen.batman_adv)
