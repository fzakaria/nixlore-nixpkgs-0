From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-card.nix: `systemd.services.expand-root-partition.script` might fail
Date: Sat, 29 Aug 2026 22:15:12 +0000
Message-ID: <554294.c5465191782@nixpkgs.nixlore.dev>
In-Reply-To: <554294@nixpkgs.nixlore.dev>
References: <554294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554294#issuecomment-5465191782
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [@r-vdp](https://github.com/r-vdp) Please try to find a better solution, see revert:
> > 
> > * [nixos/sd-image: Revert "use lsblk -npo PARTN to identify partition for sd-card expansion" #557758](https://github.com/NixOS/nixpkgs/pull/557758)
> 
> I don't think that I touched that code, I simply moved it from an activation script to a systemd service. The actual bug seems to have been introduced by the commit that changed maj:min to partnum.

Oh I'm sorry. I meant to address @mayl .
