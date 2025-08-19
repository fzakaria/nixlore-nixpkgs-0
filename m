From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flightgear: use forked openscenegraph
Date: Tue, 19 Aug 2025 20:36:53 +0000
Message-ID: <432102.rc2286276036@nixpkgs.nixlore.dev>
In-Reply-To: <432102.patch.d03caf08fd5d@nixpkgs.nixlore.dev>
References: <432102@nixpkgs.nixlore.dev> <432102.patch.d03caf08fd5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432102#discussion_r2286276036
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/flightgear/default.nix b/pkgs/games/flightgear/default.nix
> @@ -33,6 +33,21 @@
> [...]
> +  libXinerama,
> +  libtiff,
> +  libXrandr,
> +  glib,
> +  libxml2,
> +  pcre,
> +  giflib,
> +  fltk,

I'd say that passing these is fine, and using `callPackage` is fine, but as it is these are just unused arguments, aren't they?
