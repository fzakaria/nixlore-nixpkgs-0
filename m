From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:23:32 +0000
Message-ID: <440534.rc2326221720@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326221720
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/compiler-rt/default.nix b/pkgs/by-name/op/opencl-clang/llvm/compiler-rt/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +      ./darwin-targetconditionals.patch
> +      # See: https://github.com/NixOS/nixpkgs/pull/186575
> +      ./darwin-plistbuddy-workaround.patch
> +      # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
> +      ./armv7l-15.patch
> +      # Fix build on armv6l
> +      ./armv6-scudo-no-yield.patch
> +      ./armv6-scudo-libatomic.patch

Only relevant for ARMv6.
