From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ironwail: Can't find ironwail.pak
Date: Thu, 13 Aug 2026 12:03:50 +0000
Message-ID: <551949.c5280137627@nixpkgs.nixlore.dev>
In-Reply-To: <551949@nixpkgs.nixlore.dev>
References: <551949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551949#issuecomment-5280137627
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since Ironwail is based on Quakespasm, which is also in Nixpkgs, I had a look at the package for that. It appears that it avoids the problem by just putting both files in `$out/bin`:
> 
> https://github.com/NixOS/nixpkgs/blob/97f3a05a872b93da220d5ac96e39f122a5eb1b10/pkgs/by-name/qu/quakespasm/package.nix#L84-L88
> 
> Is there a particular reason for putting the files in separate directories? Otherwise the Ironwail package could just do the same.

This is actually based on the existing Quakespasm package at the time, if I recall correctly, so if that works there it should probably work here too.
