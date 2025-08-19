From: "guillaumematheron" <guillaumematheron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flightgear: use forked openscenegraph
Date: Tue, 19 Aug 2025 21:18:16 +0000
Message-ID: <432102.rc2286357756@nixpkgs.nixlore.dev>
In-Reply-To: <432102.rc2286276036@nixpkgs.nixlore.dev>
References: <432102@nixpkgs.nixlore.dev> <432102.rc2286276036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432102#discussion_r2286357756
X-GitHub-Login: guillaumematheron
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

Good catch I removed those!
