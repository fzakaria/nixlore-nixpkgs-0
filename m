From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrfeeder: Add standard-imghdr to ocrfeeder dependencies
Date: Sun, 18 Jan 2026 14:34:48 +0000
Message-ID: <480779.rc2702467547@nixpkgs.nixlore.dev>
In-Reply-To: <480779.rc2702343936@nixpkgs.nixlore.dev>
References: <480779@nixpkgs.nixlore.dev> <480779.rc2702343936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480779#discussion_r2702467547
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

It seems pretty insane to insist on that new line, especially if you agree with making a separate commit for that. Since (noticed only now) the commits also have the bad prefix - `nixpkgs/ocrfeeder` instead of `ocrfeeder`, I will merge the key change suggested here elsewhere:

- https://github.com/NixOS/nixpkgs/pull/481335
