From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher{,-unwrapped}: add missing licenses
Date: Wed, 19 Nov 2025 19:29:12 +0000
Message-ID: <463257.rc2543290279@nixpkgs.nixlore.dev>
In-Reply-To: <463257.patch.23663b83da43@nixpkgs.nixlore.dev>
References: <463257@nixpkgs.nixlore.dev> <463257.patch.23663b83da43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463257#discussion_r2543290279
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
> @@ -109,7 +109,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      asl20
> +      # Prism Launcher assets
> +      cc-by-sa-40
> +      # LibNBT++, Oxygen Icons
> +      lgpl3Plus
> +      # rainbow
> +      lgpl2Plus
> +      # libqrencode, mingw

libqrencode has never been checked into Prism's source tree, and the MinGW runtime would be dynamically linked to in Nixpkgs
