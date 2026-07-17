From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc966: bootstrap natively on riscv64-linux
Date: Fri, 17 Jul 2026 20:18:57 +0000
Message-ID: <541587.rc3605910561@nixpkgs.nixlore.dev>
In-Reply-To: <541587.rc3605151429@nixpkgs.nixlore.dev>
References: <541587@nixpkgs.nixlore.dev> <541587.rc3605151429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541587#discussion_r3605910561
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix b/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix
> @@ -0,0 +1,276 @@
> [...]
> +  };
> +
> +  meta = {
> +    homepage = "http://haskell.org/ghc";
> +    description = "Glasgow Haskell Compiler";
> +    license = lib.licenses.bsd3;
> +    platforms = builtins.attrNames ghcDebs;
> +    maintainers = [ lib.maintainers.OPNA2608 ];

Hi,
Yes, sorry I took inspiration from their package because it seemed like the most efficient approach rather than reinventing the wheel.
Sorry for the oversight; it took me quite a while and I forgot to change that.

Best Regards
