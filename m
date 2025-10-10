From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbladerf, soapybladerf: fix build for cmake 4
Date: Fri, 10 Oct 2025 07:59:41 +0000
Message-ID: <450309.rc2418833216@nixpkgs.nixlore.dev>
In-Reply-To: <450309.rc2418014388@nixpkgs.nixlore.dev>
References: <450309@nixpkgs.nixlore.dev> <450309.rc2418014388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450309#discussion_r2418833216
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbladeRF/package.nix b/pkgs/by-name/li/libbladeRF/package.nix
> @@ -2,34 +2,31 @@
> [...]
> +    tag = version;
> +    hash = "sha256-gp+OnAlECGZs4+JEWNX5Gt7LYdTFJUItpmDdJgeoJO4=";
>      fetchSubmodules = true;
>    };
>  
> -  patches = [
> -    # https://github.com/Nuand/bladeRF/issues/994
> -    ./gcc-14-calloc-fixes.diff

did so in the force push just now :)
