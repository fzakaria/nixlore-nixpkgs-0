From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Tue, 08 Dec 2026 13:25:02 +0000
Message-ID: <575192.c7518375704@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-7518375704
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `vmmon` and `vmnet` kernel modules for VMware Workstation also face the same issue
> 
> ```
> error: Cannot build '/nix/store/yifbnxkc6k2vz390ilbi2ydq0zi73ppp-linux-6.18.65-modules.drv'.
>        Reason: builder failed with exit code 123.
>        Output paths:
>          /nix/store/8likvra5fhmjhfi6chywb3spqq3pf1c3-linux-6.18.65-modules
>        Last 4 log lines:
>        > created 291 symlinks in user environment
>        > kernel version is 6.18.65
>        > cat: misc/vmmon.ko.cer: No such file or directory
>        > cat: misc/vmnet.ko.cer: No such file or directory
>        For full logs, run:
>          nix log /nix/store/yifbnxkc6k2vz390ilbi2ydq0zi73ppp-linux-6.18.65-modules.drv
> ```
> 
> NixOS 27.05 (unstable) Kernel 6.18.65 (same error with kernel 6.6, 6.12 and latest 7.3)

Same on stable 26.11
