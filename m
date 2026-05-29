From: "Sandesh282" <Sandesh282@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rhodium-libre, vt323, ostrich-sans, zilla-slab, drafting-mono: use installFonts hook
Date: Fri, 29 May 2026 11:55:19 +0000
Message-ID: <525524.rc3324145196@nixpkgs.nixlore.dev>
In-Reply-To: <525524.rc3323996326@nixpkgs.nixlore.dev>
References: <525524@nixpkgs.nixlore.dev> <525524.rc3323996326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525524#discussion_r3324145196
X-GitHub-Login: Sandesh282
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drafting-mono/package.nix b/pkgs/by-name/dr/drafting-mono/package.nix
> @@ -14,11 +16,12 @@ stdenvNoCC.mkDerivation {
> [...]
> +  nativeBuildInputs = [ installFonts ];
> +
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/share/fonts/truetype
> -    cp fonts/*/*.otf $out/share/fonts/truetype
> +    installFonts fonts/*/*.otf

Done.
