From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wineWowPackages.yabridge
Date: Tue, 06 Jan 2026 21:30:34 +0000
Message-ID: <476868.c3716437514@nixpkgs.nixlore.dev>
In-Reply-To: <476868@nixpkgs.nixlore.dev>
References: <476868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476868#issuecomment-3716437514
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for the report [@emenel](https://github.com/emenel), this is fixed by [#476467](https://github.com/NixOS/nixpkgs/pull/476467), but will probably take about 1-2 days before the fix is available in the unstable channel.
> 
> Hey, sorry if this is the wrong place to ask, but when this happens, how am I supposed to update my system and change my configuration? What am I normally supposed to do in this situation? As it stands, any time any package breaks and cancels the rebuild, I'm essentially locked away from being able to modify my configuration or add any other packages until the fix gets pushed or I remove the broken packages, but I might need those packages. Isn't there any way to just tell the rebuild to just ignore the new broken version of just that one package and keep the old version, and rebuild the rest of the system? Or at least maybe a way to undo the `nixos-rebuild switch --upgrade` and revert to the version I was using when I last successfully rebuilt my system?

if you revert your flake lock you can switch without the updates.
