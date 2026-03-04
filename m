From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libzip: enable bzip/lzma/zstd compression by default
Date: Wed, 04 Mar 2026 12:32:58 +0000
Message-ID: <496496.rc2883549350@nixpkgs.nixlore.dev>
In-Reply-To: <496496.patch.aeddad8ac181@nixpkgs.nixlore.dev>
References: <496496@nixpkgs.nixlore.dev> <496496.patch.aeddad8ac181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496496#discussion_r2883549350
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libzip/package.nix b/pkgs/by-name/li/libzip/package.nix
> @@ -6,13 +6,13 @@
> [...]
>    groff,
> -  withBzip2 ? false,
> +  withBzip2 ? true,
>    bzip2,
> -  withLZMA ? false,
> +  withLZMA ? true,
>    xz,
>    withOpenssl ? false,

Also, this is used for password-protected zip's maybe also want to enable that by default, if it's not too big, could also be replaced with GnuTLS and Nettle or mbedTLS.
