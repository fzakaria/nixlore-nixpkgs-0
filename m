From: "Th0ught09" <Th0ught09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libp11: 0.4.13 -> 0.4.16
Date: Mon, 06 Oct 2025 20:31:01 +0000
Message-ID: <449069.rc2408422560@nixpkgs.nixlore.dev>
In-Reply-To: <449069.patch.8941d341952a@nixpkgs.nixlore.dev>
References: <449069@nixpkgs.nixlore.dev> <449069.patch.8941d341952a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449069#discussion_r2408422560
X-GitHub-Login: Th0ught09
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

Out of curiosity, how did you figure this out that it needed new modules?
