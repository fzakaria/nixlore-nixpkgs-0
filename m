From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] roboto*: use installFonts
Date: Thu, 05 Mar 2026 06:52:47 +0000
Message-ID: <496792.rc2888022588@nixpkgs.nixlore.dev>
In-Reply-To: <496792.rc2887957795@nixpkgs.nixlore.dev>
References: <496792@nixpkgs.nixlore.dev> <496792.rc2887957795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496792#discussion_r2888022588
X-GitHub-Login: pancaek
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

i don't see an issue with it? I can split the commit if that's better, and do a cleanup one
