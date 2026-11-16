From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.dddvb: 0.9.40a -> 0.9.42
Date: Mon, 16 Nov 2026 21:33:15 +0000
Message-ID: <588824.r5928113748@nixpkgs.nixlore.dev>
In-Reply-To: <588824@nixpkgs.nixlore.dev>
References: <588824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588824#pullrequestreview-5928113748
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm that it also builds on aarch64-linux. Given that this bump comes from a previously listed maintainer for this derivation this seems fine to me. Thanks :)

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/588824
--------- Report for 'aarch64-linux' ---------
8 packages marked as broken and skipped:
linuxKernel.packages.linux_xanmod_latest.dddvb linuxKernel.packages.linux_xanmod.dddvb linuxKernel.packages.linux_zen.dddvb linuxKernel.packages.linux_xanmod_stable.dddvb linuxPackages_xanmod.dddvb linuxPackages_xanmod_stable.dddvb linuxPackages_zen.dddvb linuxPackages_xanmod_latest.dddvb

5 packages built:
linuxKernel.packages.linux_6_1.dddvb linuxPackages_latest.dddvb linuxKernel.packages.linux_6_12.dddvb linuxPackages.dddvb linuxKernel.packages.linux_6_6.dddvb
```

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
