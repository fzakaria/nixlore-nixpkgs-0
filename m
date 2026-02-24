From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: build from source on aarch64-darwin
Date: Tue, 24 Feb 2026 06:24:14 +0000
Message-ID: <444056.rc2844787268@nixpkgs.nixlore.dev>
In-Reply-To: <444056.rc2842335111@nixpkgs.nixlore.dev>
References: <444056@nixpkgs.nixlore.dev> <444056.rc2842335111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444056#discussion_r2844787268
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -5,20 +5,24 @@
> [...]
> +  openssl,
> +  perl,
> +  python3,
> +  stdenv,
> +  unzip,
> +  which,
>    zlib,
> -  buildPackages,

My mistake, fixed now
