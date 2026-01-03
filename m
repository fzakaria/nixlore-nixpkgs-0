From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memento: 1.6.0 -> 1.7.0 + moved to by-name + OCR (optional) support
Date: Sat, 03 Jan 2026 15:50:38 +0000
Message-ID: <476399.rc2658989340@nixpkgs.nixlore.dev>
In-Reply-To: <476399.rc2658850327@nixpkgs.nixlore.dev>
References: <476399@nixpkgs.nixlore.dev> <476399.rc2658850327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476399#discussion_r2658989340
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memento/package.nix b/pkgs/by-name/me/memento/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    ];
> +    dontWrapQtApps = true;
> +    meta = with lib; {
> +      description = "A library for Manga OCR";
> +      homepage = "https://github.com/ripose-jp/libmocr";
> +      license = licenses.gpl2;
> +      platforms = platforms.linux;
> +    };

done
