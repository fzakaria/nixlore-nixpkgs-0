From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:37:33 +0000
Message-ID: <440534.rc2326257707@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326257707
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/llvm/default.nix b/pkgs/by-name/op/opencl-clang/llvm/llvm/default.nix
> @@ -0,0 +1,369 @@
> [...]
> +        relative = "llvm";
> +        hash = "sha256-Ot45P/iwaR4hkcM3xtLwfryQNgHI6pv6ADjv98tgdZA=";
> +      })
> +
> +      # Just like the `gnu-install-dirs` patch, but for `polly`.
> +      ./gnu-install-dirs-polly.patch
> +      # Just like the `llvm-lit-cfg` patch, but for `polly`.
> +      ./polly-lit-cfg-add-libs-to-dylib-path.patch

Only relevant on Darwin.
