From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs/mangowc: 0.10.7 -> 0.10.8
Date: Mon, 22 Dec 2025 09:21:03 +0000
Message-ID: <473045.rc2639208223@nixpkgs.nixlore.dev>
In-Reply-To: <473045.rc2638058105@nixpkgs.nixlore.dev>
References: <473045@nixpkgs.nixlore.dev> <473045.rc2638058105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473045#discussion_r2639208223
X-GitHub-Login: 2hexed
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

Hi thank you for the review, I understood the first point but not quite the second one, could you explain please?
