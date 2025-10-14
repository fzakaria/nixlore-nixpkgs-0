From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dislocker: 0.7.3 -> 0.7.3-unstable-2025-09-07
Date: Tue, 14 Oct 2025 08:44:41 +0000
Message-ID: <451778.rc2428386404@nixpkgs.nixlore.dev>
In-Reply-To: <451778.rc2427376856@nixpkgs.nixlore.dev>
References: <451778@nixpkgs.nixlore.dev> <451778.rc2427376856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451778#discussion_r2428386404
X-GitHub-Login: yuannan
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

I've changed it to `0.7.3-unstable-2025-09-07`
