From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] batman-adv: 2026.3 -> 2026.4
Date: Fri, 06 Nov 2026 14:24:43 +0000
Message-ID: <584027.r5801466086@nixpkgs.nixlore.dev>
In-Reply-To: <584027@nixpkgs.nixlore.dev>
References: <584027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584027#pullrequestreview-5801466086
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/584027
--------- Report for 'aarch64-linux' ---------
10 packages marked as broken and skipped:
linuxKernel.packages.linux_5_10.batman_adv linuxKernel.packages.linux_xanmod_stable.batman_adv linuxKernel.packages.linux_xanmod.batman_adv linuxKernel.packages.linux_xanmod_latest.batman_adv linuxKernel.packages.linux_5_15.batman_adv linuxKernel.packages.linux_zen.batman_adv linuxPackages_xanmod.batman_adv linuxPackages_xanmod_latest.batman_adv linuxPackages_xanmod_stable.batman_adv linuxPackages_zen.batman_adv

1 test built:
linuxPackages.batman_adv.tests.systemd-networkd-batadv

8 packages built:
batctl linuxPackages.batman_adv linuxKernel.packages.linux_7_2.batman_adv linuxKernel.packages.linux_6_6.batman_adv linuxPackages_latest.batman_adv linuxKernel.packages.linux_6_12.batman_adv linuxKernel.packages.linux_6_1.batman_adv alfred

--------- Report for 'x86_64-linux' ---------
2 packages marked as broken and skipped:
linuxKernel.packages.linux_5_15.batman_adv linuxKernel.packages.linux_5_10.batman_adv

1 test built:
linuxPackages.batman_adv.tests.systemd-networkd-batadv

11 packages built:
batctl alfred linuxKernel.packages.linux_6_1.batman_adv linuxKernel.packages.linux_6_6.batman_adv linuxPackages.batman_adv linuxPackages_xanmod_latest.batman_adv linuxKernel.packages.linux_6_12.batman_adv linuxPackages_xanmod.batman_adv linuxPackages_latest.batman_adv linuxPackages_zen.batman_adv linuxKernel.packages.linux_7_2.batman_adv
```

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
