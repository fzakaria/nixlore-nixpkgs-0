From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rofi: 1.7.9.1 -> 2.0.0
Date: Sun, 07 Sep 2025 11:05:21 +0000
Message-ID: <440189.rc2328634013@nixpkgs.nixlore.dev>
In-Reply-To: <440189.rc2328363334@nixpkgs.nixlore.dev>
References: <440189@nixpkgs.nixlore.dev> <440189.rc2328363334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440189#discussion_r2328634013
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -47,44 +53,57 @@ stdenv.mkDerivation rec {
> [...]
> -    check
>      libstartup_notification
>      libxcb
> -    xcb-imdkit
> +    libxkbcommon
> +    pango
> +    which
> +    xcbutil

Hey, I've added them to a x11-specific section. libxkbcommon is needed for both backends; that is what I missed before.
