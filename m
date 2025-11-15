From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: 1.200 -> 1.301
Date: Sat, 15 Nov 2025 18:56:57 +0000
Message-ID: <462000.rc2530072202@nixpkgs.nixlore.dev>
In-Reply-To: <462000.patch.04dbe16402e9@nixpkgs.nixlore.dev>
References: <462000@nixpkgs.nixlore.dev> <462000.patch.04dbe16402e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462000#discussion_r2530072202
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
> @@ -20,16 +21,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    install -Dm644 variable/*.ttf -t $out/share/fonts/truetype
> -    install -Dm644 webfonts/*.woff -t $woff/share/fonts/woff
> -    popd
> -
> -    runHook postInstall
> +    install -Dm444 -t $out/share/fonts/truetype fonts/Frozen\ Fonts/*/*.ttf fonts/Variable\ Fonts/*/*.ttf
> +    install -Dm444 -t $out/share/fonts/opentype fonts/Static\ Fonts/*/*.otf fonts/NerdFonts/*/*.otf
> +    install -Dm644 -t $woff/share/fonts/woff fonts/Web\ Fonts/*/*/*.woff fonts/Web\ Fonts/*/*/*.woff2

Why `Variable Fonts` are not more installed?

Link: https://github.com/githubnext/monaspace/tree/main/fonts/Variable%20Fonts
