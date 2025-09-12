From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dart.objectbox_flutter_libs: mark as unfree, move to bluebubbles
Date: Fri, 12 Sep 2025 08:25:52 +0000
Message-ID: <442299.rc2343411899@nixpkgs.nixlore.dev>
In-Reply-To: <442299.patch.e1e864788c88@nixpkgs.nixlore.dev>
References: <442299@nixpkgs.nixlore.dev> <442299.patch.e1e864788c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442299#discussion_r2343411899
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix
> @@ -46,5 +57,6 @@ stdenv.mkDerivation {
>      runHook postInstall
>    '';
>  
> +  meta.license = lib.licenses.unfree; # the release tarball has a proprietary shared library

move to fetchzip
