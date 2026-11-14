From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_avahi:_0.8_=E2=86=92_0.9-rc5?=
Date: Sat, 14 Nov 2026 21:24:09 +0000
Message-ID: <588164.c6884416516@nixpkgs.nixlore.dev>
In-Reply-To: <588164@nixpkgs.nixlore.dev>
References: <588164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588164#issuecomment-6884416516
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NixOS/nixos-release-managers 

> > Why is this a good idea and what's the motivation? just because newer (and not picking security anymore) or more reason?
> 
> The main motivation is simplicity, removing 158 lines and adding 15. This package does not have a maintainer, and keeping it simple means it's more likely to be kept up to date. Other than that:
> 
>     * 0.8 is _six years old,_ 0.9-rc1 is two years old, and even 0.9-rc5 is five months old. There are almost 500 commits between 0.8 and 0.9-rc5, and we were patching in a tiny fraction of that. Which means that any security patch _could_ result in a massive amount of work to upgrade, making for slower security patching.
> 
>     * Easier upgrade once they eventually release 0.9, as the diff will be much smaller than by only patching in security upgrades.

For me this is not enough of a reason to allow this during a feature freeze

> > It feels weird to do this update to a release candidate just before release
> 
> The release could still be years away, based on their past release cadence. If you have information to the contrary, that would be interesting.

This was in relation to the nixos release and not of avahi
