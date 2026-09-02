From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openexr_2,ilmbase: drop
Date: Wed, 02 Sep 2026 08:12:29 +0000
Message-ID: <557460.rc3912070757@nixpkgs.nixlore.dev>
In-Reply-To: <557460.patch.5632cf764db8@nixpkgs.nixlore.dev>
References: <557460@nixpkgs.nixlore.dev> <557460.patch.5632cf764db8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557460#discussion_r3912070757
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
> @@ -61,7 +60,6 @@ stdenv.mkDerivation {
>      libxrandr
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    ilmbase

Oh fun this whole thing is broken on darwin it seems... Oh well, happy to drop the funky deps then.
