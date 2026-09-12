From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oldstandard: use installFonts
Date: Sat, 12 Sep 2026 22:21:19 +0000
Message-ID: <562704.rc3997834543@nixpkgs.nixlore.dev>
In-Reply-To: <562704.patch.e7bb6bcfed25@nixpkgs.nixlore.dev>
References: <562704@nixpkgs.nixlore.dev> <562704.patch.e7bb6bcfed25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562704#discussion_r3997834543
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/oldstandard/package.nix b/pkgs/by-name/ol/oldstandard/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenvNoCC,
>    fetchzip,
> +  installFonts,
>  }:
>  
>  stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
