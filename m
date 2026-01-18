From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpp: fix build with GCC 15
Date: Sun, 18 Jan 2026 02:57:02 +0000
Message-ID: <479794.rc2702036633@nixpkgs.nixlore.dev>
In-Reply-To: <479794.patch.6eb1b27bbc57@nixpkgs.nixlore.dev>
References: <479794@nixpkgs.nixlore.dev> <479794.patch.6eb1b27bbc57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479794#discussion_r2702036633
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
>    sourceRoot = "${finalAttrs.src.name}/src";
>  
>    enableParallelBuilding = true;
> -  env.NIX_CFLAGS_COMPILE = "-Wno-error -Wno-array-bounds -Wno-maybe-uninitialized";
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error -Wno-array-bounds -Wno-maybe-uninitialized -Wno-incompatible-pointer-types";

Please report the issue and reference in comment here
