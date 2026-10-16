From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle-components.isabelle-linter: bring isabelle-linter in-sync with nixpkgs' isabelle and add tests
Date: Fri, 16 Oct 2026 06:11:12 +0000
Message-ID: <574437.rc4291456090@nixpkgs.nixlore.dev>
In-Reply-To: <574437.patch.99ef60efece5@nixpkgs.nixlore.dev>
References: <574437@nixpkgs.nixlore.dev> <574437.patch.99ef60efece5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574437#discussion_r4291456090
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/tests/linter.nix b/pkgs/by-name/is/isabelle/tests/linter.nix
> @@ -0,0 +1,58 @@
> [...]
> +  {
> +    nativeBuildInputs = [
> +      isabelle'
> +      uutils-coreutils-noprefix
> +    ];
> +  }
> +  ''
> +    export HOME=$TMPDIR

This could be replaced with `writableTmpDirAsHomeHook` added to nativeBuildInputs
