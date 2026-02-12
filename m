From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _7zz: 25.01 -> 26.00, enable asm, _7zip-zstd: init at 25.01-v1.5.7-R4
Date: Thu, 12 Feb 2026 16:14:19 +0000
Message-ID: <489204.rc2799774348@nixpkgs.nixlore.dev>
In-Reply-To: <489204.patch.78a1bf40bfbe@nixpkgs.nixlore.dev>
References: <489204@nixpkgs.nixlore.dev> <489204.patch.78a1bf40bfbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489204#discussion_r2799774348
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
> @@ -136,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
>        ++
>          # and CPP/7zip/Compress/Rar* are unfree with the unRAR license restriction
>          # the unRAR compression code is disabled by default
> -        lib.optionals enableUnfree [ unfree ];
> +        lib.optionals enableUnfree [ unfreeRedistributable ];

I'm unclear whether the NixOS Org accept the unRAR terms in order for us to store & redistribute the source/builds both during building and for the cache
