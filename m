From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Tue, 05 Aug 2025 11:17:49 +0000
Message-ID: <428306.rc2254030359@nixpkgs.nixlore.dev>
In-Reply-To: <428306.rc2249871820@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.rc2249871820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2254030359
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

> If OfBorg can't build it, we can work with that, as long as Hydra can, and Hydra has a lot of memory. I wouldn't add any contortions just for OfBorg.

Thanks for the clarification. Since Hydra should be able to handle this, could you try triggering a build there to confirm? That would help move things forward.
