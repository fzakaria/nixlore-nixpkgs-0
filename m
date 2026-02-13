From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] middledrag: init at 1.4.2.4
Date: Fri, 13 Feb 2026 15:00:09 +0000
Message-ID: <477963.rc2804650407@nixpkgs.nixlore.dev>
In-Reply-To: <477963.patch.520deefe169c@nixpkgs.nixlore.dev>
References: <477963@nixpkgs.nixlore.dev> <477963.patch.520deefe169c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477963#discussion_r2804650407
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/middledrag/package.nix b/pkgs/by-name/mi/middledrag/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  xar,
> +  cpio,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```

Please use `finalAttrs` insead of `rec`.
