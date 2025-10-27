From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmymoney: fix build for Qt 6.10
Date: Mon, 27 Oct 2025 08:22:29 +0000
Message-ID: <456023.rc2464774291@nixpkgs.nixlore.dev>
In-Reply-To: <456023.patch.d0ee1fb2af61@nixpkgs.nixlore.dev>
References: <456023@nixpkgs.nixlore.dev> <456023.patch.d0ee1fb2af61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456023#discussion_r2464774291
X-GitHub-Login: SigmaSquadron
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

Since this is Fedora's patch, why are we not using `fetchpatch`?
