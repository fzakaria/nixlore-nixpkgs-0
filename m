From: "joinemm" <joinemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libp11: 0.4.13 -> 0.4.16
Date: Tue, 07 Oct 2025 07:54:01 +0000
Message-ID: <449069.rc2409734174@nixpkgs.nixlore.dev>
In-Reply-To: <449069.rc2408422560@nixpkgs.nixlore.dev>
References: <449069@nixpkgs.nixlore.dev> <449069.rc2408422560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449069#discussion_r2409734174
X-GitHub-Login: joinemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libp11/package.nix b/pkgs/by-name/li/libp11/package.nix
> @@ -10,17 +10,18 @@
> [...]
>      rev = "${pname}-${version}";
> -    sha256 = "sha256-teYXlPtCt6ifQDArbCJWGrYl9pdr6V7HVpU4HXTPIco=";
> +    sha256 = "sha256-uuFHchf5skoNtyXTmyGHB67hcuI1N2ILasFcf7scTWo=";
>    };
>  
>    configureFlags = [
>      "--with-enginesdir=${placeholder "out"}/lib/engines"
> +    "--with-modulesdir=${placeholder "out"}/lib/ossl-modules"

I looked through the new commits https://github.com/OpenSC/libp11/compare/libp11-0.4.13...libp11-0.4.16, and found this https://github.com/OpenSC/libp11/commit/8ff7952a811086110486162fe9c3f167ded4afe3.

The full build error also mentioned something about installing files into ossl-modules
