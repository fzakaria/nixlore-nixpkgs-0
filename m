From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Wed, 06 Aug 2025 06:54:27 +0000
Message-ID: <428306.rc2256043684@nixpkgs.nixlore.dev>
In-Reply-To: <428306.rc2249871820@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.rc2249871820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2256043684
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  buildInputs = [
> +    libffi
> +    libxml2
> +    libllvm
> +    libclang
> +    mlir
> +  ];
> +  CXXFLAGS = "-Wno-stringop-overflow";

I'm giving the other reviewers active here a chance for final objections before merging.
