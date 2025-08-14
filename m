From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve: 2024-09-18 -> 2024-09-20
Date: Thu, 14 Aug 2025 08:42:40 +0000
Message-ID: <433594.rc2275924884@nixpkgs.nixlore.dev>
In-Reply-To: <433594.rc2275911986@nixpkgs.nixlore.dev>
References: <433594@nixpkgs.nixlore.dev> <433594.rc2275911986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433594#discussion_r2275924884
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-serve/package.nix b/pkgs/by-name/ni/nix-serve/package.nix
> @@ -6,14 +6,13 @@
> [...]
>  let
> -  rev = "77ffa33d83d2c7c6551c5e420e938e92d72fec24";
> -  sha256 = "sha256-MJRdVO2pt7wjOu5Hk0eVeNbk5bK5+Uo/Gh9XfO4OlMY=";
> -  nix = nixVersions.nix_2_24;
> -  inherit (nix.perl-bindings) perl;
> +  rev = "a7e046db4b29d422fc9aac60ea6b82b31399951a";
> +  sha256 = "sha256-6ZQ0OLijq6UtOtUqRdFC19+helhU0Av6MvGCZf6XmcQ=";
> +  nix = nixVersions.stable;

Well, that would be on lix folks to resolve, but I'm also thinking overriding with a different Nix version in principle. (not that I'd need it, feel free to ignore)
