From: "DavidPesticcio" <DavidPesticcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: fix lua support
Date: Fri, 23 Jan 2026 20:59:49 +0000
Message-ID: <465246.rc2722823185@nixpkgs.nixlore.dev>
In-Reply-To: <465246.rc2717317317@nixpkgs.nixlore.dev>
References: <465246@nixpkgs.nixlore.dev> <465246.rc2717317317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465246#discussion_r2722823185
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doublecmd/package.nix b/pkgs/by-name/do/doublecmd/package.nix
> @@ -61,6 +62,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      install/linux/install.sh -I $out
>  
> +    INSTALL_PATH=$out/lib64/doublecmd
> +
> +    install -vDm 555 ${lib.getLib lua}/lib/liblua.so.5.2.4 $INSTALL_PATH

Done.
