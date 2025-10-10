From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add clang64 toolchain to pkgsCross
Date: Fri, 10 Oct 2025 21:06:00 +0000
Message-ID: <450796.rc2422086454@nixpkgs.nixlore.dev>
In-Reply-To: <450796.patch.7d034687f2e7@nixpkgs.nixlore.dev>
References: <450796@nixpkgs.nixlore.dev> <450796.patch.7d034687f2e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450796#discussion_r2422086454
X-GitHub-Login: RossComputerGuy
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

I feel like this needs a better name so people don't end up confusing it as being similar to `pkgsLLVM`.
