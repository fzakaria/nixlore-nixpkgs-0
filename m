From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems, gcc, glibc: add HPPA (PA-RISC) cross-compilation target
Date: Sat, 18 Apr 2026 10:05:56 +0000
Message-ID: <510161.rc3104977307@nixpkgs.nixlore.dev>
In-Reply-To: <510161.patch.1da60b03c94e@nixpkgs.nixlore.dev>
References: <510161@nixpkgs.nixlore.dev> <510161.patch.1da60b03c94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510161#discussion_r3104977307
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -305,6 +305,18 @@ stdenv.mkDerivation (
>          libc_cv_c_cleanup=yes
>          libc_cv_gnu89_inline=yes
>          EOF
> +      ''
> +      # HPPA's function descriptors (plabels) cause a false positive on the
> +      # alias attribute check. PIE_UNSUPPORTED was set due to a binutils bug

Can't that be fixed?
