From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuba: 0.9.2 -> 0.10.0
Date: Thu, 07 Aug 2025 03:44:13 +0000
Message-ID: <431565.rc2258887152@nixpkgs.nixlore.dev>
In-Reply-To: <431565.rc2258821570@nixpkgs.nixlore.dev>
References: <431565@nixpkgs.nixlore.dev> <431565.rc2258821570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431565#discussion_r2258887152
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuba/package.nix b/pkgs/by-name/tu/tuba/package.nix
> @@ -83,7 +87,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    mesonFlags = [
> -    (lib.mesonBool "clapper" clapperSupport)
> +    (lib.mesonBool "clapper" (if clapperSupport then "enabled" else "disabled"))

> Wasn't it correct before?

it got changed with 0.10.0, see https://github.com/GeopJr/Tuba/commit/7663de423a42b64b363ee4c948251ee41769d923

> Fails to build with this change.

it builds fine for me locally, what error do you get and which platform are you on?
