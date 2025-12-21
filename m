From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.x86_64-freebsd.pkgsStatic.ghc: fix build
Date: Sun, 21 Dec 2025 03:38:32 +0000
Message-ID: <472361.c3678413753@nixpkgs.nixlore.dev>
In-Reply-To: <472361@nixpkgs.nixlore.dev>
References: <472361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472361#issuecomment-3678413753
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something really really weird is going on!

```
nix-repl> pkgsCross.x86_64-freebsd.llvmPackages.compiler-rt.buildInputs                      
[
  «derivation /nix/store/xl4yv3inkjrp2ic00cnysnmkbhk7klrc-include-x86_64-unknown-freebsd-15.0.0.drv»
]

nix-repl> pkgsCross.x86_64-freebsd.llvmPackages.compiler-rt.propagatedBuildInputs
[ ]

nix-repl> pkgsCross.x86_64-freebsd.pkgsStatic.llvmPackages.compiler-rt.buildInputs
[ ]

nix-repl> pkgsCross.x86_64-freebsd.pkgsStatic.llvmPackages.compiler-rt.propagatedBuildInputs
[
  «derivation /nix/store/vlmzfyha8k17sbg7qn8iqamvg0rp7y7q-include-static-x86_64-unknown-freebsd-15.0.0.drv»
]
```
