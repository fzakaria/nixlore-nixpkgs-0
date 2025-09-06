From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 18:55:26 +0000
Message-ID: <440271.rc2328216700@nixpkgs.nixlore.dev>
In-Reply-To: <440271.r3192387270@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev> <440271.r3192387270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#discussion_r2328216700
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-llvm-patches.nix b/pkgs/development/compilers/ghc/common-llvm-patches.nix
> @@ -0,0 +1,128 @@
> [...]
> +  # <https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13311>
> +  (fetchpatch {
> +    name = "ghc-9.4-llvm-support-19.patch";
> +    url = "https://gitlab.haskell.org/ghc/ghc/-/commit/36bbb167f354a2fbc6c4842755f2b1e374e3580e.patch";
> +    excludes = [ ".gitlab-ci.yml" ];
> +    hash = "sha256-v8T/FtriDPbibcIDZmU2yotBoDVo+wU2+gw+CCdQlm0=";
> +  })
> +]

We could also add <https://gitlab.haskell.org/ghc/ghc/-/commit/ca03226db2db2696460bfcb8035dd3268d546706> preemptively or in a follow up.
