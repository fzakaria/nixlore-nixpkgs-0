From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13_1: init at 13.1.1
Date: Sat, 21 Feb 2026 09:08:46 +0000
Message-ID: <486717.rc2836005102@nixpkgs.nixlore.dev>
In-Reply-To: <486717.rc2835949163@nixpkgs.nixlore.dev>
References: <486717@nixpkgs.nixlore.dev> <486717.rc2835949163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486717#discussion_r2836005102
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2201,13 +2201,14 @@ with pkgs;
> [...]
>      ;
>  
>    cudaPackages_12 = cudaPackages_12_8;
>  
>    cudaPackages_13 = cudaPackages_13_0;
>  
> -  cudaPackages = recurseIntoAttrs cudaPackages_12;
> +  cudaPackages = recurseIntoAttrs cudaPackages_13_1;

Yes definitely. Removed it.
