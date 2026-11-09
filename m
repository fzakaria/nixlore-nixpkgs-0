From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] splayer-next: 1.1.0 -> 1.2.0, use bundled ffmpeg, add missing system lib
Date: Mon, 09 Nov 2026 15:03:37 +0000
Message-ID: <578621.rc4514209693@nixpkgs.nixlore.dev>
In-Reply-To: <578621.rc4513485570@nixpkgs.nixlore.dev>
References: <578621@nixpkgs.nixlore.dev> <578621.rc4513485570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578621#discussion_r4514209693
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splayer-next/package.nix b/pkgs/by-name/sp/splayer-next/package.nix
> @@ -163,10 +162,6 @@ stdenv.mkDerivation (finalAttrs: {
>        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
>        --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
>        --set-default ELECTRON_IS_DEV 0 \
> -      --prefix LD_PRELOAD : "${ffmpeg-headless.lib}/lib/libavformat.so" \
> -      --prefix LD_PRELOAD : "${ffmpeg-headless.lib}/lib/libavcodec.so" \
> -      --prefix LD_PRELOAD : "${ffmpeg-headless.lib}/lib/libavutil.so" \
> -      --prefix LD_PRELOAD : "${ffmpeg-headless.lib}/lib/libswresample.so" \

see commit message
