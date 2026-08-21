From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clasp-common-lisp: 2.7.0 -> 3.0.1
Date: Fri, 21 Aug 2026 04:36:19 +0000
Message-ID: <554892.rc3827291433@nixpkgs.nixlore.dev>
In-Reply-To: <554892.patch.a0e1081a1c72@nixpkgs.nixlore.dev>
References: <554892@nixpkgs.nixlore.dev> <554892.patch.a0e1081a1c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554892#discussion_r3827291433
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
> @@ -1,30 +1,38 @@
> [...]
> +    llvm
> +    libclang
> +    libunwind
> +    ;
>  in
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

I know the pr desc talk of a cleanup, but this also modernization of the pkg, maybe pr label should also include that.
