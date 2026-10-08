From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgdb: update download URL
Date: Thu, 08 Oct 2026 19:46:50 +0000
Message-ID: <570729.rc4223437567@nixpkgs.nixlore.dev>
In-Reply-To: <570729.patch.f27becf6c71e@nixpkgs.nixlore.dev>
References: <570729@nixpkgs.nixlore.dev> <570729.patch.f27becf6c71e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570729#discussion_r4223437567
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgdb/package.nix b/pkgs/by-name/cg/cgdb/package.nix
> @@ -12,25 +13,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  # Use autoreconfHook to replicate the steps ./autogen.sh takes
> +  autoreconfFlags = [
> +    "-I config"
> +    "--install"
> +    "--warnings=no-portability"
> +  ];

I don't remember having to set this for other packages.
