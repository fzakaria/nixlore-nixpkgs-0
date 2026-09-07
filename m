From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloudcompare: 2.13.2 -> 2.13.2-unstable-2026-08-21
Date: Mon, 07 Sep 2026 22:16:58 +0000
Message-ID: <555707.rc3952869061@nixpkgs.nixlore.dev>
In-Reply-To: <555707.patch.e6bb426ee84c@nixpkgs.nixlore.dev>
References: <555707@nixpkgs.nixlore.dev> <555707.patch.e6bb426ee84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555707#discussion_r3952869061
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudcompare/package.nix b/pkgs/by-name/cl/cloudcompare/package.nix
> @@ -57,12 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
>      gdal
>      gmp
>      laszip
> +    libusb1

Please add a comment what the dependency is for.

I know CloudCompare also offers a bundled `hidapi` that, when used, requires `libusb1`, so it'd be good to know whether adding this dep here somehow changes what is used.
