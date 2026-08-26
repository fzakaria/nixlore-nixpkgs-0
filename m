From: "timothyklim" <timothyklim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_23: 23.1.0-rc1 -> 23.1.0
Date: Wed, 26 Aug 2026 06:51:14 +0000
Message-ID: <556627.rc3860303164@nixpkgs.nixlore.dev>
In-Reply-To: <556627.rc3860108469@nixpkgs.nixlore.dev>
References: <556627@nixpkgs.nixlore.dev> <556627.rc3860108469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556627#discussion_r3860303164
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/23/llvm/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/23/llvm/gnu-install-dirs.patch
> @@ -1,5 +1,4 @@
>  diff --git a/CMakeLists.txt b/CMakeLists.txt

yes, I tried to build locally and it failed because of the patch mismatch
