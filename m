From: "starmaid" <starmaid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptsd: build all debug tools
Date: Sat, 07 Feb 2026 07:49:04 +0000
Message-ID: <487830.rc2777229057@nixpkgs.nixlore.dev>
In-Reply-To: <487830.rc2776981036@nixpkgs.nixlore.dev>
References: <487830@nixpkgs.nixlore.dev> <487830.rc2776981036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487830#discussion_r2777229057
X-GitHub-Login: starmaid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptsd/package.nix b/pkgs/by-name/ip/iptsd/package.nix
> @@ -63,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
>    mesonFlags = [
>      "-Dservice_manager=systemd"
>      "-Dsample_config=false"
> -    "-Ddebug_tools="
> +    "-Ddebug_tools=show,calibrate"

Sounds like a fine idea. All tools are built [by default](https://github.com/linux-surface/iptsd/blob/a83bc1232f7096f8b33b50fdbda249cd640de670/meson_options.txt#L18) but none had any more [dependencies](https://github.com/linux-surface/iptsd/blob/a83bc1232f7096f8b33b50fdbda249cd640de670/src/meson.build#L138C17-L138C29).
