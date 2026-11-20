From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream: 1.1.3 -> 1.2.3
Date: Fri, 20 Nov 2026 23:16:10 +0000
Message-ID: <560255.rc4648786848@nixpkgs.nixlore.dev>
In-Reply-To: <560255.patch.fde436f93550@nixpkgs.nixlore.dev>
References: <560255@nixpkgs.nixlore.dev> <560255.patch.fde436f93550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560255#discussion_r4648786848
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
> @@ -103,32 +96,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      curl
>      cairo
> -    gdk-pixbuf
>      pango
> -    librsvg
>      bash-completion
> +    vips
> +    wayland

This should be linux-only, this broke darwin.
