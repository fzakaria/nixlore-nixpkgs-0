From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Tue, 27 Oct 2026 07:24:09 +0000
Message-ID: <577231.rc4386059811@nixpkgs.nixlore.dev>
In-Reply-To: <577231.rc4380846107@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.rc4380846107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4386059811
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
> @@ -50,14 +50,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    # The build script checks for magic files like `Qt5` or `Qt6`
>    # in order to determine which graphical toolkit tomboy-ng will
>    # be built on. Yes, this is something that upstream actually does:
>    # https://github.com/tomboy-notes/tomboy-ng/blob/619da85e4e11a7d20cd7f050b6b9d960a0e11a38/scripts/PKGBUILD.Qt6#L74
>    preBuild = ''
>      touch Qt6
> +  ''

That `$SDKROOT is only easily available at runtime
