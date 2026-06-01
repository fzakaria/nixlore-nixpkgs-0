From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efficient-compression-tool: fix segfault with gcc15
Date: Mon, 01 Jun 2026 18:45:21 +0000
Message-ID: <517041.rc3336413117@nixpkgs.nixlore.dev>
In-Reply-To: <517041.rc3211644142@nixpkgs.nixlore.dev>
References: <517041@nixpkgs.nixlore.dev> <517041.rc3211644142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517041#discussion_r3336413117
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efficient-compression-tool/package.nix b/pkgs/by-name/ef/efficient-compression-tool/package.nix
> @@ -22,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    ./ect-gcc-15-O3-fix.patch

Done.
