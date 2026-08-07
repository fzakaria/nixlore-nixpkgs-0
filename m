From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: 1.8.2 -> 1.8.3
Date: Fri, 07 Aug 2026 21:36:14 +0000
Message-ID: <538223.rc3738913120@nixpkgs.nixlore.dev>
In-Reply-To: <538223.rc3652892658@nixpkgs.nixlore.dev>
References: <538223@nixpkgs.nixlore.dev> <538223.rc3652892658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538223#discussion_r3738913120
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
> @@ -22,39 +25,50 @@ let
> [...]
> -    libunarr
> +    qt6.qtsvg
> +    qt6.qtbase
> +    zlib
> +    bzip2
> +    xz
> +    gtk3
>    ];

I don't know why this was marked as "resolved".
`unarr` files are still being installed into `$out/lib` and `$out/include`.
Please apply this change.
