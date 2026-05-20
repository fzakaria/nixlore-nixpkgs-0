From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exfat: migrate to fuse3, set meta.hompeage explicitly
Date: Wed, 20 May 2026 09:55:37 +0000
Message-ID: <521739.rc3272943417@nixpkgs.nixlore.dev>
In-Reply-To: <521739.rc3266939666@nixpkgs.nixlore.dev>
References: <521739@nixpkgs.nixlore.dev> <521739.rc3266939666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521739#discussion_r3272943417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exfat/package.nix b/pkgs/by-name/ex/exfat/package.nix
> @@ -14,15 +14,15 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "relan";
>      repo = "exfat";
> -    rev = "v${finalAttrs.version}";
> +    tag = "v${finalAttrs.version}";
>      sha256 = "sha256-5m8fiItEOO6piR132Gxq6SHOPN1rAFTuTVE+UI0V00k=";

Has stays the same for me
