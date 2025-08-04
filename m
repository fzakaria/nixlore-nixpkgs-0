From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Mon, 04 Aug 2025 03:47:17 +0000
Message-ID: <428306.rc2250335804@nixpkgs.nixlore.dev>
In-Reply-To: <428306.rc2250334230@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.rc2250334230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2250335804
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    echo "CXXFLAGS=$CXXFLAGS"
> +    ls -l ${libllvm.dev}/lib/cmake/llvm/LLVMConfig.cmake
> +    ls -l ${libclang.dev}/lib/cmake/clang/ClangConfig.cmake
> +    ls -l ${mlir.dev}/lib/cmake/mlir/MLIRConfig.cmake
> +  '';
> +  preBuild = ''
> +    echo "Setting GCC memory limit"
> +    ulimit -v $((6 * 1024 * 1024)) # 限制为 6GB

> Now I'm curious how many languages Nixpkgs contains comments in.
> 
> I hate to be that guy, but it probably should be in English.

My bad, I've replaced it.
