From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:18:24 +0000
Message-ID: <440534.rc2326217466@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326217466
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/clang/default.nix b/pkgs/by-name/op/opencl-clang/llvm/clang/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +      mv $out/bin/set-xcode-analyzer $python/bin
> +    fi
> +    mv $out/share/clang/*.py $python/share/clang
> +    rm $out/bin/c-index-test
> +    patchShebangs $python/bin
> +
> +    mkdir -p $dev/bin
> +    cp bin/{clang-tblgen,clang-tidy-confusable-chars-gen,clang-pseudo-gen} $dev/bin

No point to installing these developer tools.
