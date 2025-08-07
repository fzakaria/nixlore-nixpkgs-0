From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Thu, 07 Aug 2025 08:56:43 +0000
Message-ID: <430180.rc2259618511@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2259618511
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiledb/package.nix b/pkgs/by-name/ti/tiledb/package.nix
> @@ -122,7 +122,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = {
> -    description = "TileDB allows you to manage the massive dense and sparse multi-dimensional array data";
> +    description = "Allows you to manage the massive dense and sparse multi-dimensional array data";

```suggestion
    description = "Allows you to manage massive dense and sparse multi-dimensional array data";
```
