From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-card.nix: `systemd.services.expand-root-partition.script` might fail
Date: Sat, 29 Aug 2026 18:56:07 +0000
Message-ID: <554294.c5464246605@nixpkgs.nixlore.dev>
In-Reply-To: <554294@nixpkgs.nixlore.dev>
References: <554294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554294#issuecomment-5464246605
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @r-vdp Please try to find a better solution, see revert:
> 
> - https://github.com/NixOS/nixpkgs/pull/557758

I don't think that I touched that code, I simply moved it from an activation script to a systemd service. The actual bug seems to have been introduced by the commit that changed maj:min to partnum.
