From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add clang64 toolchain to pkgsCross
Date: Sat, 11 Oct 2025 00:47:14 +0000
Message-ID: <450796.rc2422334160@nixpkgs.nixlore.dev>
In-Reply-To: <450796.rc2422086454@nixpkgs.nixlore.dev>
References: <450796@nixpkgs.nixlore.dev> <450796.rc2422086454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450796#discussion_r2422334160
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

Clang 64 is a name that only makes since *within* the MSYS2 family of toolchains, where MinGW is a baseline assumption.

I would call it `ucrt64-llvm`.
