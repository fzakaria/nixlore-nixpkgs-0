From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsies: 2026.01.26 -> 2026.04.06
Date: Fri, 01 May 2026 17:15:53 +0000
Message-ID: <514683.rc3174274383@nixpkgs.nixlore.dev>
In-Reply-To: <514683.rc3160121476@nixpkgs.nixlore.dev>
References: <514683@nixpkgs.nixlore.dev> <514683.rc3160121476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514683#discussion_r3174274383
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
> @@ -18,17 +18,22 @@ let
> [...]
>    };
>  
>    patches = [
> +    (fetchpatch {
> +      name = "allow-newer-async-lru.patch";
> +      url = "https://codeberg.org/plotski/upsies/commit/86e4961977451f78348aa9807f8a73bda8fa4c48.patch";
> +      sha256 = "sha256-WHhsWCQkkCLBByoGnxw127c/grbjkLDsenytchFUweI=";
> +    })

Probably but then we risk running into a situation where upstream adds another bound and we just ignore it, fasely.
