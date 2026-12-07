From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duperemove: modernize
Date: Mon, 07 Dec 2026 17:55:04 +0000
Message-ID: <598832.rc4829674018@nixpkgs.nixlore.dev>
In-Reply-To: <598832.patch.c8a93fdf07ac@nixpkgs.nixlore.dev>
References: <598832@nixpkgs.nixlore.dev> <598832.patch.c8a93fdf07ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598832#discussion_r4829674018
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duperemove/package.nix b/pkgs/by-name/du/duperemove/package.nix
> @@ -42,18 +40,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      xxhash
>    ];
>  
> -  makeFlags = [
> -    "PREFIX=${placeholder "out"}"
> -    "VERSION=v${finalAttrs.version}"
> -  ];
> +  env = {

Is env instead of make flags the new standard?
