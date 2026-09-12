From: "preprocessor" <preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oldstandard: use installFonts
Date: Sat, 12 Sep 2026 22:26:22 +0000
Message-ID: <562704.rc3997849657@nixpkgs.nixlore.dev>
In-Reply-To: <562704.rc3997831249@nixpkgs.nixlore.dev>
References: <562704@nixpkgs.nixlore.dev> <562704.rc3997831249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562704#discussion_r3997849657
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/oldstandard/package.nix b/pkgs/by-name/ol/oldstandard/package.nix
> @@ -14,11 +15,12 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ installFonts ];
> +
>    installPhase = ''
>      runHook preInstall
>  
> -    install -m444 -Dt $out/share/fonts/opentype *.otf
> -    install -m444 -Dt $out/share/doc/${pname}-${version}    FONTLOG.txt
> +    install -m444 -Dt $out/share/doc/${pname}-${version} FONTLOG.txt

Oh, sorry I forgot I had done that. I don't mind to change it back :+1:
