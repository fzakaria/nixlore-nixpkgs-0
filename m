From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlojet: Fix outdated source and homepage URL
Date: Thu, 26 Nov 2026 14:34:05 +0000
Message-ID: <592620.rc4709811662@nixpkgs.nixlore.dev>
In-Reply-To: <592620.patch.1dc36069287e@nixpkgs.nixlore.dev>
References: <592620@nixpkgs.nixlore.dev> <592620.patch.1dc36069287e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592620#discussion_r4709811662
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nl/nlojet/package.nix b/pkgs/by-name/nl/nlojet/package.nix
> @@ -1,29 +1,28 @@
> [...]
> -  patches = [
> -    ./nlojet_clang_fix.patch
> -  ];
> -
>    env.CXXFLAGS = "-std=c++11";
>  
>    # error: no member named 'finite' in the global namespace; did you mean simply 'finite'?
>    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Dfinite=isfinite";

These can be removed too.
