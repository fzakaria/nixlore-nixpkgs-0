From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs/mangowc: 0.10.7 -> 0.10.8
Date: Sun, 04 Jan 2026 19:10:50 +0000
Message-ID: <473045.rc2659866698@nixpkgs.nixlore.dev>
In-Reply-To: <473045.rc2638058105@nixpkgs.nixlore.dev>
References: <473045@nixpkgs.nixlore.dev> <473045.rc2638058105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473045#discussion_r2659866698
X-GitHub-Login: SuperSandro2000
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

I think we can leave it as one commit but we should definitely mention the version update in the standard syntax like `mangowc: 0.10.7 -> 0.10.8`
