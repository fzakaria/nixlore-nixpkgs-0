From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 17:31:09 +0000
Message-ID: <440273.rc2328775776@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2328647562@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2328647562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328775776
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/libclc/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/17/libclc/gnu-install-dirs.patch
> @@ -0,0 +1,10 @@
> +--- a/libclc.pc.in
> ++++ b/libclc.pc.in
> +@@ -1,5 +1,5 @@
> +-includedir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@
> +-libexecdir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_DATADIR@/clc
> ++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
> ++libexecdir=@CMAKE_INSTALL_FULL_DATADIR@/clc

Rather, it looks like the commit should delete it from the LLVM 16 tree too. Not sure how that got lost.
