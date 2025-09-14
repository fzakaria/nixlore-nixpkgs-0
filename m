From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: correct extra "throw", add missing dates
Date: Sun, 14 Sep 2025 10:57:41 +0000
Message-ID: <442683.rc2347255195@nixpkgs.nixlore.dev>
In-Reply-To: <442683.patch.3d256aaf8adc@nixpkgs.nixlore.dev>
References: <442683@nixpkgs.nixlore.dev> <442683.patch.3d256aaf8adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442683#discussion_r2347255195
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1465,34 +1452,32 @@ mapAliases {
> [...]
> +  linux_testing_bcachefs = throw "'linux_testing_bcachefs' has been removed, please use 'linux_latest', any kernel version at least 6.7, or any other linux kernel with bcachefs support"; # Added 2023-11-18, modified 2024-01-09
>  
>    linuxstopmotion = stopmotion; # Added 2024-11-01
>  
>    lixVersions = lixPackageSets.renamedDeprecatedLixVersions; # Added 2025-03-20, warning in ../tools/package-management/lix/default.nix
>  
> -  llvmPackages_git = (callPackages ../development/compilers/llvm { }).git;
> +  llvmPackages_git = (callPackages ../development/compilers/llvm { }).git; # Added 2024-08-02

This really looks like it shouldn't be an alias, but out of scope for here.
