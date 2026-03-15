From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: fix tests with proj 9.8.0
Date: Sun, 15 Mar 2026 17:42:07 +0000
Message-ID: <499843.rc2937063654@nixpkgs.nixlore.dev>
In-Reply-To: <499843.patch.b3fefb80d8da@nixpkgs.nixlore.dev>
References: <499843@nixpkgs.nixlore.dev> <499843.patch.b3fefb80d8da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499843#discussion_r2937063654
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
> @@ -92,6 +93,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-W9MSZP+qmG7r2SzjOXbeYebY5vx8z8cpySv/sGyj42Y=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "fix-test-ogr-geojson";
> +      url = "https://github.com/OSGeo/gdal/commit/01a8dbb1e2eb64ba98888255d116d23d6e165ee5.patch?full_index=1";
> +      hash = "sha256-JpDc/0pkLR76qI90MKRP09HUMAqnUZoLVb5+y3AaftA=";

```suggestion
      hash = "sha256-RlngFpBc21UW4Tj+XEElg76cVWg7xZwee7R3ioMosLg=";
```
