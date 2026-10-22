From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Thu, 22 Oct 2026 09:06:44 +0000
Message-ID: <577231.rc4346482888@nixpkgs.nixlore.dev>
In-Reply-To: <577231.patch.76390bb2d75d@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.patch.76390bb2d75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4346482888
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

should I replace it with `lib.platforms.unix` ?
