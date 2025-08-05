From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Tue, 05 Aug 2025 18:23:26 +0000
Message-ID: <428306.rc2255033724@nixpkgs.nixlore.dev>
In-Reply-To: <428306.rc2249871820@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.rc2249871820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2255033724
X-GitHub-Login: Acture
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

Thanks, that’s reassuring. Since there are no further concerns and OfBorg failure is acceptable, is there anything else I should do to move this PR forward? Or would it be possible for a maintainer to merge it at this point?
