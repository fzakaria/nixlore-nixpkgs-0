From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Sat, 09 Sep 2023 22:02:44 +0000
Message-ID: <254299.rc1320658997@nixpkgs.nixlore.dev>
In-Reply-To: <254299.r1618696747@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.r1618696747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1320658997
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/obj2voxel/default.nix b/pkgs/tools/graphics/obj2voxel/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ ];
> +
> +  meta = with lib; {
> +    description = "Convert OBJ and STL files to voxels, with support for textures.";

```suggestion
    description = "Convert OBJ and STL files to voxels, with support for textures";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
