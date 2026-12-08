From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pirate-radio-launcher: init at 0.14.0
Date: Tue, 08 Dec 2026 16:32:46 +0000
Message-ID: <598414.rc4844085704@nixpkgs.nixlore.dev>
In-Reply-To: <598414.rc4844045263@nixpkgs.nixlore.dev>
References: <598414@nixpkgs.nixlore.dev> <598414.rc4844045263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598414#discussion_r4844085704
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pirate-radio-launcher/package.nix b/pkgs/by-name/pi/pirate-radio-launcher/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    openssl
> +    glib
> +    gtk3
> +    gdk-pixbuf
> +    cairo
> +    webkitgtk_4_1
> +    libsoup_3
> +    stdenv

You can remove `stdenv` from `buildInputs`. It is not needed because `autoPatchelfHook` already finds `libstdc++` and `libgcc_s`.
