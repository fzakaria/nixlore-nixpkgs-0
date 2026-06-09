From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libretro-mame
Date: Tue, 09 Jun 2026 07:37:02 +0000
Message-ID: <528815.c4657330872@nixpkgs.nixlore.dev>
In-Reply-To: <528815@nixpkgs.nixlore.dev>
References: <528815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528815#issuecomment-4657330872
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > nix build github:nixos/nixpkgs/e8a1394ebfa6a0267ac1c26959e5672e755f6f85#libretro.mame
> > ```
> 
> Worked with substitution ofc, but deleting it and running `nix build --offline ...` failed with a similar error to before. I then tried on a second machine and it hangs the whole system after a while?

This seems to be an issue with your specific machine since the compiler is segfaulting without reason.

For the second machine, building MAME is relatively resource intensive so if your machine is weak it can hang the system after a while.

Can you post both of your machine specs?
