From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dislocker: 0.7.3 -> 0.7.3-unstable-2025-09-07
Date: Mon, 13 Oct 2025 21:40:50 +0000
Message-ID: <451778.rc2427376856@nixpkgs.nixlore.dev>
In-Reply-To: <451778.patch.ca4788621e32@nixpkgs.nixlore.dev>
References: <451778@nixpkgs.nixlore.dev> <451778.patch.ca4788621e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451778#discussion_r2427376856
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
> @@ -5,56 +5,34 @@
> [...]
> +  fuse3,
> +  mbedtls,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "dislocker";
> -  version = "0.7.3";
> +  version = "0.7.3-20250907";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
