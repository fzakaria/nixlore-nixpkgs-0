From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc966: bootstrap natively on riscv64-linux
Date: Sun, 02 Aug 2026 09:49:40 +0000
Message-ID: <541587.rc3698607790@nixpkgs.nixlore.dev>
In-Reply-To: <541587.patch.b433eb067ebd@nixpkgs.nixlore.dev>
References: <541587@nixpkgs.nixlore.dev> <541587.patch.b433eb067ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541587#discussion_r3698607790
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -66,7 +97,9 @@ let
>      targetPackages.stdenv.cc
>      targetPackages.stdenv.cc.bintools
>      coreutils # for cat
> -  ];
> +  ]
> +  # GHC 9.6 has no ncg for riscv64, is use llvm

Did you mean the following?


```suggestion
  # GHC 9.6 has no NCG for riscv64, it uses LLVM.
```
