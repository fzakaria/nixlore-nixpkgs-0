From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_23: 23.1.0-rc1 -> 23.1.0
Date: Wed, 26 Aug 2026 06:14:24 +0000
Message-ID: <556627.rc3860108469@nixpkgs.nixlore.dev>
In-Reply-To: <556627.patch.696e62d0c73c@nixpkgs.nixlore.dev>
References: <556627@nixpkgs.nixlore.dev> <556627.patch.696e62d0c73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556627#discussion_r3860108469
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/23/llvm/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/23/llvm/gnu-install-dirs.patch
> @@ -1,5 +1,4 @@
>  diff --git a/CMakeLists.txt b/CMakeLists.txt

Was the changes here necessary? Didn't run into needing this in #546736.
