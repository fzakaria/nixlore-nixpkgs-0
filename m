From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad-unstable: update/fix
Date: Tue, 28 Oct 2025 09:26:28 +0000
Message-ID: <456350.rc2468690864@nixpkgs.nixlore.dev>
In-Reply-To: <456350@nixpkgs.nixlore.dev>
References: <456350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456350#discussion_r2468690864
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib3mf/package.nix b/pkgs/by-name/li/lib3mf/package.nix
> @@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = [
> -    "-DCMAKE_INSTALL_INCLUDEDIR=include/lib3mf"
> +    "-DCMAKE_INSTALL_INCLUDEDIR=${placeholder "dev"}/include/lib3mf"

what is that placeholder for?
