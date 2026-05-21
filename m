From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libmamba: 2.4.0 -> 2.6.2
Date: Thu, 21 May 2026 21:35:06 +0000
Message-ID: <522767.rc3284494917@nixpkgs.nixlore.dev>
In-Reply-To: <522767.patch.39c7f28bb277@nixpkgs.nixlore.dev>
References: <522767@nixpkgs.nixlore.dev> <522767.patch.39c7f28bb277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522767#discussion_r3284494917
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
> @@ -36,25 +37,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    libarchive
>      zstd
> -    bzip2
>    ];
>  
>    cmakeFlags = [
>      (lib.cmakeBool "BUILD_LIBMAMBA" true)
> +    (lib.cmakeBool "BUILD_LIBMAMBA_SPDLOG" true)

This could also be separated into its own package if preferred. I don't think it should though.
