From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: split unwrapped package, prepare for qt6 build
Date: Sat, 20 Dec 2025 14:45:11 +0000
Message-ID: <471324.rc2637153038@nixpkgs.nixlore.dev>
In-Reply-To: <471324.patch.1be52aee9121@nixpkgs.nixlore.dev>
References: <471324@nixpkgs.nixlore.dev> <471324.patch.1be52aee9121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471324#discussion_r2637153038
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krita-unwrapped/package.nix b/pkgs/by-name/kr/krita-unwrapped/package.nix
> @@ -1,70 +1,50 @@
> [...]
> -  SDL2,
> -  zug,
> +  mlt,
> +  opencolorio,
> +  openexr,
> +  openjpeg,
>    pkg-config,
> +  poppler,

poppler was previously poppler-qt5, it's now ending up as poppler-glib.
