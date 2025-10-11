From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add clang64 toolchain to pkgsCross
Date: Sat, 11 Oct 2025 01:33:16 +0000
Message-ID: <450796.rc2422360953@nixpkgs.nixlore.dev>
In-Reply-To: <450796.rc2422086454@nixpkgs.nixlore.dev>
References: <450796@nixpkgs.nixlore.dev> <450796.rc2422086454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450796#discussion_r2422360953
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -369,7 +369,14 @@ rec {
>      libc = "ucrt"; # This distinguishes the mingw (non posix) toolchain
>    };
>  
> -  # LLVM-based mingw-w64 for ARM
> +  # LLVM-based urct64s
> +  clang64 = {

we shouldn't call it `*msy2*`, because things with msys2 in the name are like cygwin. (It is confusing that msys2 is a specific thing, a cygwin fork, and a distro of both msys2 and non-msys2 things.)
