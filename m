From: "preprocessor" <preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oldstandard: use installFonts
Date: Sat, 12 Sep 2026 22:40:54 +0000
Message-ID: <562704.rc3997879739@nixpkgs.nixlore.dev>
In-Reply-To: <562704.rc3997867172@nixpkgs.nixlore.dev>
References: <562704@nixpkgs.nixlore.dev> <562704.rc3997867172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562704#discussion_r3997879739
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/oldstandard/package.nix b/pkgs/by-name/ol/oldstandard/package.nix
> @@ -2,23 +2,25 @@
> [...]
> -stdenvNoCC.mkDerivation rec {
> +stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "oldstandard";
>    version = "2.2";
>  
>    src = fetchzip {
> -    url = "https://github.com/akryukov/oldstand/releases/download/v${version}/${pname}-${version}.otf.zip";
> +    url = "https://github.com/akryukov/oldstand/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.otf.zip";

:+1:
