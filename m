From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nullfsvfs: 0.27 -> 0.28 & mark broken on kernels >= 7.4
Date: Tue, 17 Nov 2026 13:51:44 +0000
Message-ID: <588758.r5939673401@nixpkgs.nixlore.dev>
In-Reply-To: <588758@nixpkgs.nixlore.dev>
References: <588758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588758#pullrequestreview-5939673401
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for bumping :)

It builds on aarch64-linux:

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/588758
--------- Report for 'aarch64-linux' ---------
8 packages marked as broken and skipped:
linuxKernel.packages.linux_zen.nullfsvfs linuxPackages_zen.nullfsvfs linuxPackages_xanmod.nullfsvfs linuxKernel.packages.linux_xanmod_stable.nullfsvfs linuxPackages_xanmod_stable.nullfsvfs linuxKernel.packages.linux_xanmod.nullfsvfs linuxPackages_xanmod_latest.nullfsvfs linuxKernel.packages.linux_xanmod_latest.nullfsvfs

5 packages built:
linuxKernel.packages.linux_6_1.nullfsvfs linuxPackages_latest.nullfsvfs linuxKernel.packages.linux_6_6.nullfsvfs linuxKernel.packages.linux_6_12.nullfsvfs linuxPackages.nullfsvfs
```

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
