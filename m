From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher{,-unwrapped}: add missing licenses
Date: Wed, 19 Nov 2025 19:27:06 +0000
Message-ID: <463257.rc2543282198@nixpkgs.nixlore.dev>
In-Reply-To: <463257.patch.23663b83da43@nixpkgs.nixlore.dev>
References: <463257@nixpkgs.nixlore.dev> <463257.patch.23663b83da43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463257#discussion_r2543282198
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
> @@ -109,7 +109,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ofl
> +      # lionshead, toml++, vcpkg, qr-code-generator
> +      mit
> +      # cmark
> +      bsd2
> +      # Gamemode, LocalPeer
> +      bsd3
> +      # quazip

We dynamically link to this here, so it's not needed
