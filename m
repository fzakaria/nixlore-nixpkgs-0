From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename fetchzip -> fetchArchive
Date: Wed, 04 May 2022 11:56:12 +0000
Message-ID: <142204.rc864745426@nixpkgs.nixlore.dev>
In-Reply-To: <142204.patch.ff251ce4a0db@nixpkgs.nixlore.dev>
References: <142204@nixpkgs.nixlore.dev> <142204.patch.ff251ce4a0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142204#discussion_r864745426
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -24,7 +24,7 @@ stdenv.mkDerivation {
>  }
>  ```
>  
> -The main difference between `fetchurl` and `fetchzip` is in how they store the contents. `fetchurl` will store the unaltered contents of the URL within the Nix store. `fetchzip` on the other hand will decompress the archive for you, making files and directories directly accessible in the future. `fetchzip` can only be used with archives. Despite the name, `fetchzip` is not limited to .zip files and can also be used with any tarball.
> +The main difference between `fetchurl` and `fetchArchive` is in how they store the contents. `fetchurl` will store the unaltered contents of the URL within the Nix store. `fetchArchive` on the other hand will decompress the archive for you, making files and directories directly accessible in the future. `fetchArchive` can only be used with archives. Despite the name, `fetchArchive` is not limited to .zip files and can also be used with any tarball.

The last part of this paragraph can be removed.
