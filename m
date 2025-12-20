From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: split unwrapped package, prepare for qt6 build
Date: Sat, 20 Dec 2025 16:23:35 +0000
Message-ID: <471324.rc2637201324@nixpkgs.nixlore.dev>
In-Reply-To: <471324.rc2637153038@nixpkgs.nixlore.dev>
References: <471324@nixpkgs.nixlore.dev> <471324.rc2637153038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471324#discussion_r2637201324
X-GitHub-Login: sifmelcara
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

Thank you I pushed a fix, I don't have access to the machine capable of testing it right now, will test tomorrow.

`poppler` was resolved to `poppler-qt5` (`libsForQt5.poppler`) probably because `libsForQt5.callPackage` was used to call the package.
