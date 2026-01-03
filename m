From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ffmpeg: enable MinGW cross-compilation
Date: Sat, 03 Jan 2026 21:25:13 +0000
Message-ID: <476638.rc2659158669@nixpkgs.nixlore.dev>
In-Reply-To: <476638.patch.f83f8bd045ff@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev> <476638.patch.f83f8bd045ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638#discussion_r2659158669
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsamplerate/package.nix b/pkgs/by-name/li/libsamplerate/package.nix
> @@ -31,7 +39,6 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.bsd2;
>      maintainers = with lib.maintainers; [ lovek323 ];
>      platforms = lib.platforms.all;
> -    # Linker is unhappy with the `.def` file.
> -    broken = stdenv.hostPlatform.isMinGW;
> +    broken = false;

Remove this
