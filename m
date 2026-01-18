From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrfeeder: Add standard-imghdr to ocrfeeder dependencies
Date: Sun, 18 Jan 2026 12:07:52 +0000
Message-ID: <480779.rc2702361531@nixpkgs.nixlore.dev>
In-Reply-To: <480779.rc2702343936@nixpkgs.nixlore.dev>
References: <480779@nixpkgs.nixlore.dev> <480779.rc2702343936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480779#discussion_r2702361531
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

> Sounds good, I'll make another commit for this!

I really prefer you won't :) unless you will make substantial other readability improvements. TBH I don't understand why people care all that much about newlines. If you were more involved with this expression in general I wouldn't have mind, but otherwise I prefer not :pray: .
