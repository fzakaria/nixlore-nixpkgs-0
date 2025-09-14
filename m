From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dart.objectbox_flutter_libs: mark as unfree, move to bluebubbles
Date: Sun, 14 Sep 2025 10:59:36 +0000
Message-ID: <442299.rc2347256238@nixpkgs.nixlore.dev>
In-Reply-To: <442299.rc2343436766@nixpkgs.nixlore.dev>
References: <442299@nixpkgs.nixlore.dev> <442299.rc2343436766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442299#discussion_r2347256238
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix
> @@ -18,11 +18,13 @@ let
>      aarch64-linux = "aarch64";
>    };
>  
> -  objectbox-sync = fetchzip {
> -    url = "https://github.com/objectbox/objectbox-c/releases/download/v4.0.2/objectbox-sync-linux-${arch}.tar.gz";
> +  objectbox-c = fetchzip {
> +    # version is kept in sync by upstream, https://github.com/objectbox/objectbox-dart/blob/befffe65689f596edb5494a41998bba60a0fd3b6/flutter_libs/linux/CMakeLists.txt#L47

I think it is better to use the source code version. It is better to move to bluebubbles.
