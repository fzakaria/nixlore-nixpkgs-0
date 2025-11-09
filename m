From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Sun, 09 Nov 2025 16:24:48 +0000
Message-ID: <459340.rc2508154054@nixpkgs.nixlore.dev>
In-Reply-To: <459340.patch.a9352160f133@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev> <459340.patch.a9352160f133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340#discussion_r2508154054
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-lsp/default.nix b/pkgs/development/python-modules/pytest-lsp/default.nix
> @@ -3,28 +3,28 @@
> [...]
>  
>    build-system = [
>      hatchling
>    ];
>  
>    dependencies = [
> -    pygls
> +    pygls_2

`packaging` is also required since https://github.com/swyddfa/lsp-devtools/commit/5a800cbdd8d276ec6bd01d9bc31c7e1ea47f80b2.
