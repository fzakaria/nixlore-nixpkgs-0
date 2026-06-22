From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-graphics-compiler: 2.34.4 -> 2.36.3
Date: Mon, 22 Jun 2026 21:58:17 +0000
Message-ID: <532799.rc3455678968@nixpkgs.nixlore.dev>
In-Reply-To: <532799.patch.ae42e997011b@nixpkgs.nixlore.dev>
References: <532799@nixpkgs.nixlore.dev> <532799.patch.ae42e997011b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532799#discussion_r3455678968
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
> @@ -1,18 +1,19 @@
> [...]
>    level-zero,
>    libva,
>    gitUpdater,
>  }:
>  
>  let
>    inherit (lib) cmakeBool;
> +  intel-graphics-compiler = callPackage ./intel-graphics-compiler.nix { };

Maybe a comment here, why this was necessary?
