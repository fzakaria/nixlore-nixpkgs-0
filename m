From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:23:14 +0000
Message-ID: <440534.rc2326221537@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326221537
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/compiler-rt/default.nix b/pkgs/by-name/op/opencl-clang/llvm/compiler-rt/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +        url = "https://github.com/llvm/llvm-project/commit/7939ce39dac0078fef7183d6198598b99c652c88.patch";
> +        stripLen = 1;
> +        hash = "sha256-tGqXsYvUllFrPa/r/dsKVlwx5IrcJGccuR1WAtUg7/o=";
> +      })
> +      # Prevent a compilation error on darwin
> +      ./darwin-targetconditionals.patch
> +      # See: https://github.com/NixOS/nixpkgs/pull/186575
> +      ./darwin-plistbuddy-workaround.patch

Only relevant for Darwin.
