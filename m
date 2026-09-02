From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] batman-adv: 2026.2 -> 2026.3
Date: Wed, 02 Sep 2026 08:37:02 +0000
Message-ID: <559034.r5087413976@nixpkgs.nixlore.dev>
In-Reply-To: <559034@nixpkgs.nixlore.dev>
References: <559034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559034#pullrequestreview-5087413976
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did ran an successful nixpkgs-review on this (report see below).

I'm somewhat reluctant with the backport but there seem to be at least security related fixes and it doesn't seem realistically feasible to do targeted backports. With the 5.10 kernel not being the default i'm leaning towards it being an acceptable amount of breakage.

```
--------- Report for 'x86_64-linux' ---------
1 package marked as broken and skipped:
linuxKernel.packages.linux_5_10.batman_adv

1 test built:
nixosTests.systemd-networkd-batadv

12 packages built:
alfred batctl linuxKernel.packages.linux_5_15.batman_adv linuxKernel.packages.linux_6_1.batman_adv linuxKernel.packages.linux_6_12.batman_adv linuxKernel.packages.linux_6_18.batman_adv linuxKernel.packages.linux_6_6.batman_adv linuxKernel.packages.linux_7_1.batman_adv linuxKernel.packages.linux_7_2.batman_adv linuxKernel.packages.linux_xanmod.batman_adv linuxKernel.packages.linux_xanmod_latest.batman_adv linuxKernel.packages.linux_zen.batman_adv

--------- Report for 'aarch64-linux' ---------
5 packages marked as broken and skipped:
linuxKernel.packages.linux_5_10.batman_adv linuxKernel.packages.linux_xanmod.batman_adv linuxKernel.packages.linux_xanmod_latest.batman_adv linuxKernel.packages.linux_xanmod_stable.batman_adv linuxKernel.packages.linux_zen.batman_adv

1 test built:
nixosTests.systemd-networkd-batadv

9 packages built:
alfred batctl linuxKernel.packages.linux_5_15.batman_adv linuxKernel.packages.linux_6_1.batman_adv linuxKernel.packages.linux_6_12.batman_adv linuxKernel.packages.linux_6_18.batman_adv linuxKernel.packages.linux_6_6.batman_adv linuxKernel.packages.linux_7_1.batman_adv linuxKernel.packages.linux_7_2.batman_adv
```

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
