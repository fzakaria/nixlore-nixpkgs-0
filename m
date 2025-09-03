From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling: 1.0 -> 1.2
Date: Wed, 03 Sep 2025 05:39:58 +0000
Message-ID: <439741.rc2317814998@nixpkgs.nixlore.dev>
In-Reply-To: <439741.rc2317468853@nixpkgs.nixlore.dev>
References: <439741@nixpkgs.nixlore.dev> <439741.rc2317468853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439741#discussion_r2317814998
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
> @@ -34,41 +34,41 @@
> [...]
> -    sparseCheckout = [ "clang" ];
> +    repo = "cling";
> +    rev = "v${version}";
> +    sha256 = "sha256-ay9FXANJmB/+AdnCR4WOKHuPm6P88wLqoOgiKJwJ8JM=";
>    };
>  
> -  llvm = llvmPackages_13.llvm.override { enableSharedLibraries = false; };
> +  llvm = llvmPackages_18.llvm.override { enableSharedLibraries = false; };

This was a fix for #306782 but `xeus-cling` seems to work without it now. I'll remove it.
