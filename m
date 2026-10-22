From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: add darwin support
Date: Thu, 22 Oct 2026 07:40:32 +0000
Message-ID: <577194.rc4345723364@nixpkgs.nixlore.dev>
In-Reply-To: <577194@nixpkgs.nixlore.dev>
References: <577194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577194#discussion_r4345723364
X-GitHub-Login: philocalyst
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

i mean no other darwin targets are supported now, so just darwin i believe
