From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] roboto*: use installFonts
Date: Thu, 05 Mar 2026 08:25:48 +0000
Message-ID: <496792.rc2888461789@nixpkgs.nixlore.dev>
In-Reply-To: <496792.patch.b69c072c5616@nixpkgs.nixlore.dev>
References: <496792@nixpkgs.nixlore.dev> <496792.patch.b69c072c5616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496792#discussion_r2888461789
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roboto-slab/package.nix b/pkgs/by-name/ro/roboto-slab/package.nix
> @@ -15,15 +16,16 @@ stdenv.mkDerivation {
> [...]
> -  installPhase = ''
> -    mkdir -p $out/share/fonts/truetype
> -    cp -a fonts/static/*.ttf $out/share/fonts/truetype/
> -  '';
> -
>    outputHashAlgo = "sha256";
>    outputHashMode = "recursive";
>    outputHash = "0g663npi5lkvwcqafd4cjrm90ph0nv1lig7d19xzfymnj47qpj8x";

```suggestion
```


These lines should be removed as they are a diffrent hash than what would be produced by the current derivation.
