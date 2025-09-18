From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 14:41:07 +0000
Message-ID: <439258.rc2359667334@nixpkgs.nixlore.dev>
In-Reply-To: <439258.r3240122509@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.r3240122509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2359667334
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -114,6 +114,22 @@ in
> [...]
> +      #   oneshot
> +      #     w64-ref:      OK (0.03s)
> +      #       +++ OK, passed 100 tests.
> +      #     w64-examples: FAIL
> +      #       tests/xxhash-tests.hs:21:
> +      #       expected: 2768807632077661767
> +      #        but got: 13521078365639231154
> +      # I pretend I do not see it...

Have you reported this issue upstream? Please link it.
