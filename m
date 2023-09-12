From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Tue, 12 Sep 2023 14:51:20 +0000
Message-ID: <254299.rc1323166758@nixpkgs.nixlore.dev>
In-Reply-To: <254299.patch.ad3ba37b20ae@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.patch.ad3ba37b20ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1323166758
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "Convert OBJ and STL files to voxels, with support for textures";
> +    mainProgram = "obj2voxel";
> +    homepage = "https://github.com/Eisenwave/obj2voxel/blob/master/README.adoc";
> +    license = licenses.mit;
> +    platforms = platforms.all;

Maybe
```suggestion
    platforms = platforms.unix;
```
is more appropriate.
