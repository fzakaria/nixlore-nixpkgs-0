From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textadept: 12.9 -> 13.0
Date: Sun, 08 Nov 2026 12:17:53 +0000
Message-ID: <557964.rc4506176542@nixpkgs.nixlore.dev>
In-Reply-To: <557964.patch.bb6ebef4eb5c@nixpkgs.nixlore.dev>
References: <557964@nixpkgs.nixlore.dev> <557964.patch.bb6ebef4eb5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557964#discussion_r4506176542
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textadept/package.nix b/pkgs/by-name/te/textadept/package.nix
> @@ -4,42 +4,57 @@
> [...]
>  
> -  ''
> -  + lib.concatStringsSep "\n" (
> -    lib.mapAttrsToList (name: params: "ln -s ${fetchurl params} $PWD/build/_deps/${name}") (
> -      import ./deps.nix
> -    )
> -  );
> +  doCheck = false;

Any comments on what kinds of tests fail?
