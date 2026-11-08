From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput-gestures: 2.79 -> 2.81
Date: Sun, 08 Nov 2026 09:18:21 +0000
Message-ID: <542459.rc4505695319@nixpkgs.nixlore.dev>
In-Reply-To: <542459.patch.b2ba0050d271@nixpkgs.nixlore.dev>
References: <542459@nixpkgs.nixlore.dev> <542459.patch.b2ba0050d271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542459#discussion_r4505695319
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libinput-gestures/package.nix b/pkgs/by-name/li/libinput-gestures/package.nix
> @@ -1,24 +1,24 @@
> [...]
> -  libinput,
> -  wmctrl,
> -  python3,
> -  coreutils,
> -  xdotool ? null,
> -  extraUtilsPath ? lib.optional (xdotool != null) xdotool,
> +{ lib
> +, stdenv

Please make sure to format with nixfmt, not a different tool
