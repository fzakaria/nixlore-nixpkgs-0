From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: use installFonts hook
Date: Fri, 03 Apr 2026 22:56:27 +0000
Message-ID: <500040.rc3034672541@nixpkgs.nixlore.dev>
In-Reply-To: <500040.rc3008260082@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev> <500040.rc3008260082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040#discussion_r3034672541
X-GitHub-Login: pancaek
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

If you have thoughts on how the hook should work, feel free to open a question issue or a draft PR. There's not much use discussing that hidden in a comment chain
