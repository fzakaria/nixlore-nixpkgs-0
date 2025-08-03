From: "kylerisse" <kylerisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrct2: 0.4.24 -> 0.4.25
Date: Sun, 03 Aug 2025 17:56:43 +0000
Message-ID: <430617.rc2250076963@nixpkgs.nixlore.dev>
In-Reply-To: <430617.patch.294792c9053a@nixpkgs.nixlore.dev>
References: <430617@nixpkgs.nixlore.dev> <430617.patch.294792c9053a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430617#discussion_r2250076963
X-GitHub-Login: kylerisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
> @@ -103,10 +103,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = [
> -    "-DDOWNLOAD_OBJECTS=OFF"
> -    "-DDOWNLOAD_OPENMSX=OFF"
> -    "-DDOWNLOAD_OPENSFX=OFF"
> -    "-DDOWNLOAD_TITLE_SEQUENCES=OFF"
> +    (lib.cmakeBool "DOWNLOAD_OBJECTS" false)

Nice!
