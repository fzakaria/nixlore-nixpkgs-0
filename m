From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sat, 06 Sep 2025 17:13:58 +0000
Message-ID: <440273.rc2327961590@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2324892174@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2324892174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2327961590
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
> @@ -22,42 +22,38 @@ runCommand "llvm-binutils-${version}"
> [...]
> -      mkdir -p $out/bin
> -      for prog in ${lld}/bin/*; do
> -        ln -s $prog $out/bin/${targetPrefix}$(basename $prog)
> -      done
> -      for prog in ${llvm}/bin/*; do
> -        ln -sf $prog $out/bin/${targetPrefix}$(basename $prog)
> -      done
> +  (''

Will fix.
