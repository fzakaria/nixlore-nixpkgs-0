From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: add static packages
Date: Wed, 17 Dec 2025 11:44:24 +0000
Message-ID: <459002.rc2626738086@nixpkgs.nixlore.dev>
In-Reply-To: <459002.patch.b707bde4ea0f@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev> <459002.patch.b707bde4ea0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002#discussion_r2626738086
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
> @@ -54,29 +55,21 @@ bash.runCommand "${pname}-${version}"
> [...]
>      cd coreutils-${version}
>  
> -    # Configure
> -    export CC="tcc -B ${tinycc.libs}/lib"
> -    export LD=tcc
> -    export LDFLAGS="-L ./lib"
> -    bash ./configure ${lib.concatStringsSep " " configureFlags}
> +      # Configure

Shall we de-indent this as well?
