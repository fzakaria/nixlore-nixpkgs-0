From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtree: 1.13.3 -> 1.13.5, adopt
Date: Mon, 16 Feb 2026 09:54:43 +0000
Message-ID: <490848.rc2811564370@nixpkgs.nixlore.dev>
In-Reply-To: <490848.rc2810350025@nixpkgs.nixlore.dev>
References: <490848@nixpkgs.nixlore.dev> <490848.rc2810350025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490848#discussion_r2811564370
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtree/package.nix b/pkgs/by-name/gt/gtree/package.nix
> @@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
>      "-s"
>      "-w"
>      "-X=main.Version=${finalAttrs.version}"
> -    "-X=main.Revision=${finalAttrs.src.rev}"
> +    "-X=main.Revision=${finalAttrs.src.tag}"
>    ];
>  
>    passthru.tests = {

The `nix-update` can still mostly update packages without the `updateScript`, unless they have a very special updating logic. Setting it is probably more stable tho :+1:
