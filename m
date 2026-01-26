From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to pkgs/by-name
Date: Mon, 26 Jan 2026 14:11:17 +0000
Message-ID: <483842.rc2727762281@nixpkgs.nixlore.dev>
In-Reply-To: <483842.patch.777f5590d305@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev> <483842.patch.777f5590d305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842#discussion_r2727762281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swftools/package.nix b/pkgs/by-name/sw/swftools/package.nix
> @@ -1,13 +1,14 @@
> [...]
>    fetchurl,
>    freetype,
>    libjpeg,
>    zlib,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv'.mkDerivation rec {

```suggestion
gccStdenv.mkDerivation rec {
```
