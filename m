From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 17:19:08 +0000
Message-ID: <440273.rc2328771843@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2328638285@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2328638285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328771843
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/clang/purity.patch b/pkgs/development/compilers/llvm/15/clang/purity.patch
> @@ -11,13 +11,12 @@ diff --git a/lib/Driver/ToolChains/Gnu.cpp b/lib/Driver/ToolChains/Gnu.cpp
>  index fe3c0191bb..c6a482bece 100644
>  --- a/lib/Driver/ToolChains/Gnu.cpp
>  +++ b/lib/Driver/ToolChains/Gnu.cpp

More misunderstanding of the semantics of `getVersionFile` on my part. Will fix.
