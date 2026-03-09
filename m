From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.6.4 -> 25H2u1
Date: Mon, 09 Mar 2026 09:48:48 +0000
Message-ID: <495055.c4022497383@nixpkgs.nixlore.dev>
In-Reply-To: <495055@nixpkgs.nixlore.dev>
References: <495055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495055#issuecomment-4022497383
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I don't know why the action runner failed, but locally it ran fine.

Added the backport label, so as soon as this is merged (@vifino) the bot tries to cherry-pick the commit and opens a backport PR to review.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495055`
Commit: `4fce4d008099f6f6a2af12cb48269dab2f8bd653`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- linuxKernel.packages.linux_5_10.vmware
- linuxKernel.packages.linux_5_15.vmware
- linuxKernel.packages.linux_6_1.vmware
- linuxKernel.packages.linux_6_12.vmware
- linuxKernel.packages.linux_hardened.vmware (linuxKernel.packages.linux_6_12_hardened.vmware)
- linuxPackages.vmware (linuxKernel.packages.linux_6_18.vmware)
- linuxPackages_latest.vmware (linuxKernel.packages.linux_6_19.vmware)
- linuxKernel.packages.linux_6_6.vmware
- linuxPackages_lqx.vmware (linuxKernel.packages.linux_lqx.vmware)
- linuxPackages_xanmod.vmware (linuxKernel.packages.linux_xanmod.vmware)
- linuxPackages_xanmod_latest.vmware (linuxKernel.packages.linux_xanmod_latest.vmware, linuxPackages_xanmod_stable.vmware)
- linuxPackages_zen.vmware (linuxKernel.packages.linux_zen.vmware)
- vmware-workstation

</details
