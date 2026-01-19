From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_22: init 22.1.0-rc1; llvmPackages_git: 22.0.0-unstable-2026-01-11 -> 23.0.0-unstable-2026-01-18
Date: Mon, 19 Jan 2026 18:35:47 +0000
Message-ID: <481543.rc2705775210@nixpkgs.nixlore.dev>
In-Reply-To: <481543.patch.68098c20d0b7@nixpkgs.nixlore.dev>
References: <481543@nixpkgs.nixlore.dev> <481543.patch.68098c20d0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481543#discussion_r2705775210
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4859,6 +4859,14 @@ with pkgs;
> [...]
>  
> +      llvmPackages_22 = llvmPackagesSet."22";
> +      clang_22 = llvmPackages_21.clang;
> +      lld_22 = llvmPackages_21.lld;
> +      lldb_22 = llvmPackages_21.lldb;
> +      llvm_22 = llvmPackages_21.llvm;
> +      bolt_22 = llvmPackages_21.bolt;
> +      flang_22 = llvmPackages_21.flang;

Shouldn't these use `llvmPackages_22`?
