From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: add withVimKeys
Date: Thu, 18 Dec 2025 21:35:17 +0000
Message-ID: <471886.rc2632721565@nixpkgs.nixlore.dev>
In-Reply-To: <471886.patch.b6581cc7e458@nixpkgs.nixlore.dev>
References: <471886@nixpkgs.nixlore.dev> <471886.patch.b6581cc7e458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471886#discussion_r2632721565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htop/package.nix b/pkgs/by-name/ht/htop/package.nix
> @@ -11,21 +12,28 @@
> [...]
>      owner = "htop-dev";
>      repo = "htop";
> -    tag = version;
> +    tag = finalAttrs.version;
>      hash = "sha256-fVqQwXbJus2IVE1Bzf3yJJpKK4qcZN/SCTX1XYkiHhU=";
>    };
>  
> +  patches = lib.optional withVimKeys (fetchpatch2 {

I will probably not test this explicitly when updating htop.
