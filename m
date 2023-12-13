From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Wed, 13 Dec 2023 16:29:51 +0000
Message-ID: <254299.rc1425603957@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1323160629@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1323160629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1425603957
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
> @@ -67,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = with lib; {
>      description = "Convert OBJ and STL files to voxels, with support for textures";
>      mainProgram = "obj2voxel";
> +    homepage = "https://github.com/Eisenwave/obj2voxel/blob/master/README.adoc";

I sometimes abuse `meta.downloadPage` for the repo url.
