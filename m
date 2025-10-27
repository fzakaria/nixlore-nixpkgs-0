From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmymoney: fix build for Qt 6.10
Date: Mon, 27 Oct 2025 10:01:51 +0000
Message-ID: <456023.rc2465069679@nixpkgs.nixlore.dev>
In-Reply-To: <456023.rc2464774291@nixpkgs.nixlore.dev>
References: <456023@nixpkgs.nixlore.dev> <456023.rc2464774291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456023#discussion_r2465069679
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmymoney/package.nix b/pkgs/by-name/km/kmymoney/package.nix
> @@ -77,6 +77,10 @@ stdenv.mkDerivation (finalAttrs: {
>      python3.pkgs.woob
>    ];
>  
> +  patches = [
> +    ./kmymoney-fix-build-against-qt-6-10.patch
> +  ];

Changed to `fetchpatch` with https://github.com/NixOS/nixpkgs/compare/4ea4f4a28cf453f11d50d04dcdde05518baa3664..e9560c0661aa8d635ced15d30cfda3b13bfc41ed
