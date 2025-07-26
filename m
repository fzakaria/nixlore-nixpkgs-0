From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Sat, 26 Jul 2025 10:41:08 +0000
Message-ID: <428306.rc2232840039@nixpkgs.nixlore.dev>
In-Reply-To: <428306.patch.0075e5fa7952@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.patch.0075e5fa7952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2232840039
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  clang,
> +  mlir,
> +  version,
> +  python3,
> +  buildLlvmTools,
> +  patches ? [ ],
> +  devExtraCmakeFlags ? [ ],
> +  fetchpatch,

Unused — please also check for others.
