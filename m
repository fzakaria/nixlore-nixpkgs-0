From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher{,-unwrapped}: add missing licenses
Date: Wed, 19 Nov 2025 19:28:03 +0000
Message-ID: <463257.rc2543286473@nixpkgs.nixlore.dev>
In-Reply-To: <463257.patch.23663b83da43@nixpkgs.nixlore.dev>
References: <463257@nixpkgs.nixlore.dev> <463257.patch.23663b83da43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463257#discussion_r2543286473
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
> @@ -109,7 +109,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      lgpl21Plus
> +      # QT, qdcss
> +      lgpl3Only
> +      # Breeze Icons
> +      gpl3Plus
> +      # Material Design Icons
> +      ofl
> +      # lionshead, toml++, vcpkg, qr-code-generator

Everything after lionshead is dynamically linked to or non existent in the current version of Prism
