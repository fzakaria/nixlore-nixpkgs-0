From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: use installFonts hook
Date: Mon, 30 Mar 2026 15:47:29 +0000
Message-ID: <500040.rc3010666677@nixpkgs.nixlore.dev>
In-Reply-To: <500040.rc3008260082@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev> <500040.rc3008260082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040#discussion_r3010666677
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -85,16 +87,6 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    '';
>  
> -  installPhase = ''
> -    runHook preInstall
> -
> -    mkdir -p $out/share/fonts/truetype $out/share/fonts/woff2
> -    cp build/fonts/*/*.ttf $out/share/fonts/truetype/
> -    cp build/fonts/*/*.woff2 $out/share/fonts/woff2/

> > seperately for the seperation
> 
> orly? 😅
> 
> Well I would vote that merge request should come before this one is touched. Personally, I prefer splitting out the variable fonts too & have in a few of my derivations.

CC @Sigmanificient & @pancaek I would love to have your feedback on this as you initiated this movement.
