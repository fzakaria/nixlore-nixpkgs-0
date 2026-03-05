From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] roboto*: use installFonts
Date: Thu, 05 Mar 2026 06:38:28 +0000
Message-ID: <496792.rc2887957795@nixpkgs.nixlore.dev>
In-Reply-To: <496792.patch.aae62105afad@nixpkgs.nixlore.dev>
References: <496792@nixpkgs.nixlore.dev> <496792.patch.aae62105afad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496792#discussion_r2887957795
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roboto-serif/package.nix b/pkgs/by-name/ro/roboto-serif/package.nix
> @@ -1,32 +1,26 @@
> [...]
> +    "webfont"
>    ];
>  
> -  installPhase = ''
> -    runHook preInstall
> -
> -    install -Dm644 variable/*.ttf -t $out/share/fonts/truetype
> +  src = fetchzip {

The switch to fetchzip is a unrelated changeband should not be done in this pr.
