From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 21:26:15 +0000
Message-ID: <440271.rc2328370859@nixpkgs.nixlore.dev>
In-Reply-To: <440271.rc2328216700@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev> <440271.rc2328216700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#discussion_r2328370859
X-GitHub-Login: emilazy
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

Yeah, sure, why not. LLVM bumps for everyone!

Generally it seems probably best to wait until the bump lands in a stable version, but there’s at least already an alpha version out for 9.14.
