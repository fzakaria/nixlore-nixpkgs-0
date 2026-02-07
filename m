From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.plopp: 25.11.0 -> 26.2.0
Date: Sat, 07 Feb 2026 17:40:59 +0000
Message-ID: <487066.c3864923426@nixpkgs.nixlore.dev>
In-Reply-To: <487066@nixpkgs.nixlore.dev>
References: <487066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487066#issuecomment-3864923426
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM.
> 
> It's fine on Darwin. Some upstream package has been marked as broken on darwin (but still builds with `NIXPKGS_ALLOW_BROKEN=1`) so I'll have to find it.

It is `scipp`:

https://github.com/NixOS/nixpkgs/blob/14e7e3628ad9c6bee2bff8aa2fae8a931c3e1ccf/pkgs/development/python-modules/scipp/default.nix#L106-L111

I wrote these lines and they are no longer relevant.
