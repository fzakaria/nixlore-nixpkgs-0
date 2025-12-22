From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs/mangowc: 0.10.7 -> 0.10.8
Date: Mon, 22 Dec 2025 15:54:05 +0000
Message-ID: <473045.rc2640363376@nixpkgs.nixlore.dev>
In-Reply-To: <473045.rc2638058105@nixpkgs.nixlore.dev>
References: <473045@nixpkgs.nixlore.dev> <473045.rc2638058105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473045#discussion_r2640363376
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mangowc/package.nix b/pkgs/by-name/ma/mangowc/package.nix
> @@ -57,6 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
>      xwayland
>    ];
>  
> +  NIX_CFLAGS_COMPILE = [
> +    "-USYSCONFDIR"
> +    "-DSYSCONFDIR=\"${placeholder "out"}/etc\""
> +  ];
> +

i meant the PR where you introduce the NixOS module, cuz the change is related to the config file placement in _that_ PR
