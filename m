From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: add static packages
Date: Wed, 17 Dec 2025 11:45:45 +0000
Message-ID: <459002.rc2626742186@nixpkgs.nixlore.dev>
In-Reply-To: <459002.patch.5e289682c977@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev> <459002.patch.5e289682c977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002#discussion_r2626742186
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/mes.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/mes.nix
> @@ -53,17 +45,17 @@ bash.runCommand "${pname}-${version}"
> [...]
> -    # Configure
> -    export CC="tcc -B ${tinycc.libs}/lib"
> -    bash ./configure \
> -      --build=${buildPlatform.config} \
> -      --host=${hostPlatform.config} \
> -      --disable-nls \
> -      --prefix=$out
> +      # Configure

Could we de-indent here as well?
