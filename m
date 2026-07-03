From: "Erizur" <Erizur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: AMD RDNA3 fails to load driver, falls back to software renderer (swrast)
Date: Fri, 03 Jul 2026 06:32:11 +0000
Message-ID: <538006.c4873230000@nixpkgs.nixlore.dev>
In-Reply-To: <538006@nixpkgs.nixlore.dev>
References: <538006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538006#issuecomment-4873230000
X-GitHub-Login: Erizur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is very likely y'all have software installed from multiple channels, which makes things generally confusing.

All of my software aside from one or two exceptions from flake sources are from the unstable channel.

> Have you **rebooted**? In particular, is the mesa version in `/run/opengl-driver` up to date as well as your packages? e.g. run
> 
> realpath /run/opengl-driver/lib

I always reboot after upgrading. Either way, while checking over this I realized I had a totally different problem on my end so my reproduction isn't valid here anymore, so I'll proceed to comment over my original post. Sorry about that.
