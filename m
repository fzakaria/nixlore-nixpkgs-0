From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: add static packages
Date: Wed, 17 Dec 2025 11:45:53 +0000
Message-ID: <459002.rc2626742567@nixpkgs.nixlore.dev>
In-Reply-To: <459002.patch.5e289682c977@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev> <459002.patch.5e289682c977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002#discussion_r2626742567
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix
> @@ -54,21 +46,21 @@ bash.runCommand "${pname}-${version}"
> [...]
> -    export ac_cv_sizeof_long_long=8
> -    export ac_cv_header_netdb_h=no
> -    bash ./configure \
> -      --prefix=$out \
> -      --build=${buildPlatform.config} \
> -      --host=${hostPlatform.config} \
> -      --disable-nls
> +      # Configure

Could we de-indent here as well?
