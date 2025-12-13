From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: 6.2.12 -> 15.1.0, add columnar
Date: Sat, 13 Dec 2025 22:10:12 +0000
Message-ID: <451922.rc2616558265@nixpkgs.nixlore.dev>
In-Reply-To: <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
References: <451922@nixpkgs.nixlore.dev> <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451922#discussion_r2616558265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/columnar.nix b/pkgs/by-name/ma/manticoresearch/columnar.nix
> @@ -0,0 +1,164 @@
> [...]
> +      license = lib.licenses.asl20;
> +      platforms = lib.platforms.all;
> +    };
> +  });
> +  streamvbyte = stdenv.mkDerivation (finalAttrs: {
> +    pname = "streamvbyte";
> +    version = "efdd9dace81a4a8f844267631879b500c6d913cf"; # see SVB_GITHUB in columnar's cmake/GetStreamvbyte.cmake
> +    src = fetchzip {

same as above
