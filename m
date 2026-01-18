From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrfeeder: Add standard-imghdr to ocrfeeder dependencies
Date: Sun, 18 Jan 2026 15:41:53 +0000
Message-ID: <480779.rc2702514356@nixpkgs.nixlore.dev>
In-Reply-To: <480779.rc2702343936@nixpkgs.nixlore.dev>
References: <480779@nixpkgs.nixlore.dev> <480779.rc2702343936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480779#discussion_r2702514356
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocrfeeder/package.nix b/pkgs/by-name/oc/ocrfeeder/package.nix
> @@ -55,9 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
>          reportlab
>          odfpy
>          pygobject3
> +        standard-imghdr
>        ]
>      ))
>    ];
> +

> its really not insane and the prefix is also acceptable, if anything, it only helps understanding where we're merging the PR, you may have a look at other PRs if you're unsure

As for the commits separation, newlines and readability, Nixpkgs doesn't have concrete rules written unfortunately, but that is a WIP - see https://github.com/NixOS/nixpkgs/pull/400934 . As for the commit prefix, there is no debate, see https://github.com/NixOS/nixpkgs/pull/431688 .
