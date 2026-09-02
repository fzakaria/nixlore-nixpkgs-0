From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catdoc: apply debian patches
Date: Wed, 02 Sep 2026 11:20:31 +0000
Message-ID: <559054.rc3913531626@nixpkgs.nixlore.dev>
In-Reply-To: <559054.patch.6aee981752a8@nixpkgs.nixlore.dev>
References: <559054@nixpkgs.nixlore.dev> <559054.patch.6aee981752a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559054#discussion_r3913531626
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catdoc/package.nix b/pkgs/by-name/ca/catdoc/package.nix
> @@ -16,9 +16,41 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = [
>      (fetchpatch {
> -      url = "https://sources.debian.org/data/main/c/catdoc/1:0.95-4.1/debian/patches/05-CVE-2017-11110.patch";
> +      url = "https://sources.debian.org/data/main/c/catdoc/1:0.95-6/debian/patches/01-amd64_fixes.patch";
> +      sha256 = "sha256-aIbtmYm291mo4Sfm1KaucnvmUi9RgbXGexInfOQxxug=";

```suggestion
      hash = "sha256-aIbtmYm291mo4Sfm1KaucnvmUi9RgbXGexInfOQxxug=";
```
