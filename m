From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Wed, 04 Mar 2026 09:16:19 +0000
Message-ID: <495715.rc2882670002@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc2877974253@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc2877974253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2882670002
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vollkorn/package.nix b/pkgs/by-name/vo/vollkorn/package.nix
> @@ -16,13 +17,13 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      runHook preInstall
>  
>      mkdir -pv $out/share/{doc/${pname}-${version},fonts/{opentype,truetype,WOFF,WOFF2}}
>      cp -v {Fontlog,OFL-FAQ,OFL}.txt $out/share/doc/${pname}-${version}/
> -    cp -v PS-OTF/*.otf $out/share/fonts/opentype
> -    cp -v TTF/*.ttf $out/share/fonts/truetype
>      cp -v WOFF/*.woff $out/share/fonts/WOFF
>      cp -v WOFF2/*.woff2 $out/share/fonts/WOFF2

@yzhou216 see the font package `barlow` as an example.
