From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Wed, 13 Dec 2023 16:00:26 +0000
Message-ID: <254299.rc1425565424@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1323160629@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1323160629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1425565424
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
> @@ -67,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = with lib; {
>      description = "Convert OBJ and STL files to voxels, with support for textures";
>      mainProgram = "obj2voxel";
> +    homepage = "https://github.com/Eisenwave/obj2voxel/blob/master/README.adoc";

Changed it to point right to the repo as this is how many other packages also do it currently. I still think repo and homepage are not synonymous, and there ought to be an extra field, with the current meaning of "homepage" with that fallback being emulated by doing a `meta.homepage or meta.repo`.
