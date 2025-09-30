From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Tue, 30 Sep 2025 08:47:04 +0000
Message-ID: <438672.rc2390378618@nixpkgs.nixlore.dev>
In-Reply-To: <438672.rc2390366112@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev> <438672.rc2390366112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#discussion_r2390378618
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
> @@ -22,71 +25,101 @@
> [...]
> +    gmp
> +    mpfr
> +    lz4
> +    qt5.qtbase
> +  ]
> +  ++ lib.optionals cudaSupport [
> +    cudatoolkit
> +    cudaPackages.cuda_cudart.static

Also a bit confusing to call these `pythonDeps`
