From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrfeeder: Add standard-imghdr to ocrfeeder dependencies
Date: Sun, 18 Jan 2026 11:47:55 +0000
Message-ID: <480779.rc2702349440@nixpkgs.nixlore.dev>
In-Reply-To: <480779.rc2702343936@nixpkgs.nixlore.dev>
References: <480779@nixpkgs.nixlore.dev> <480779.rc2702343936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480779#discussion_r2702349440
X-GitHub-Login: 2hexed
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

The newline is nice to have for readability, unsure why it wasn't there in the first place
