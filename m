From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: add darwin support
Date: Thu, 22 Oct 2026 07:49:55 +0000
Message-ID: <577194.rc4345800448@nixpkgs.nixlore.dev>
In-Reply-To: <577194.rc4345723364@nixpkgs.nixlore.dev>
References: <577194@nixpkgs.nixlore.dev> <577194.rc4345723364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577194#discussion_r4345800448
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
> @@ -153,6 +166,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.lazarus.freepascal.org";
>      license = lib.licenses.gpl2Plus;
>      maintainers = with lib.maintainers; [ raskin ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];

I've seen packages with `lib.platforms.unix`. What do you think?
