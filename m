From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Fri, 25 Sep 2026 14:26:11 +0000
Message-ID: <519077.rc4105488626@nixpkgs.nixlore.dev>
In-Reply-To: <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev> <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#discussion_r4105488626
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut2004/game.nix b/pkgs/by-name/ut/ut2004/game.nix
> @@ -0,0 +1,172 @@
> [...]
> +    icon_src=ut2004/Help/Unreal.ico
> +    mkdir -p icons/hicolor/{16x16,32x32,48x48}
> +    magick -background none "$icon_src[5]" icons/hicolor/16x16/ut2004.png
> +    magick -background none "$icon_src[7]" icons/hicolor/32x32/ut2004.png
> +    magick -background none "$icon_src[6]" icons/hicolor/48x48/ut2004.png
> +  '';
> +
> +  installPhase = ''

Missing phase hooks as well.
