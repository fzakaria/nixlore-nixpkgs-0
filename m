From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-compose: 1.64.1 -> 1.73.0
Date: Tue, 12 Aug 2025 18:07:52 +0000
Message-ID: <432850.c3180445540@nixpkgs.nixlore.dev>
In-Reply-To: <432850@nixpkgs.nixlore.dev>
References: <432850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432850#issuecomment-3180445540
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> >  error: hash mismatch in fixed-output derivation '/nix/store/apz095cscbdmdznargqr05l0q2g7pibs-source.drv':
> >          specified: sha256-fV0yuANSZyJlPGZ/nt5q9Bz6ps5bKM8gtLmNmfPMMoU=
> >             got:    sha256-oqScez+Ms01/TyGo3HmhtEgofIbpLqQtEyQH6kxVGrw=
> > ```
> > 
> > Unreproducible package?
> 
> Maybe this? https://github.com/NixOS/nixpkgs/issues/8567

No, the .git directories are removed correctly
