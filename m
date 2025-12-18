From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: add withVimKeys
Date: Thu, 18 Dec 2025 21:36:28 +0000
Message-ID: <471886.rc2632725044@nixpkgs.nixlore.dev>
In-Reply-To: <471886.rc2632721565@nixpkgs.nixlore.dev>
References: <471886@nixpkgs.nixlore.dev> <471886.rc2632721565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471886#discussion_r2632725044
X-GitHub-Login: thiagokokada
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

That is fine, it is not expect for you to.
