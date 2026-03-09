From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8761b-firmware: rtk1395 -> 162105963
Date: Mon, 09 Mar 2026 13:49:28 +0000
Message-ID: <486340.c4023930553@nixpkgs.nixlore.dev>
In-Reply-To: <486340@nixpkgs.nixlore.dev>
References: <486340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486340#issuecomment-4023930553
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This firmware is a mess, there isn't really an "official" release, there are just a bunch of files floating around on the internet.
> 
> The previous version of this package was actually redundant, as those files (with what looks to be the same version, though the files differ) are already in the `linux-firmware` package.

Good catch. I was absolutely not aware of that. I remember creating this after I somehow got it to work hoping that someone might benefit from this being in nixpkgs.

Anyway, sadly I no longer even have the hardware to test this in any meaningful way, so I should better remove myself as maintainer from this.
