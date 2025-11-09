From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Sun, 09 Nov 2025 17:40:45 +0000
Message-ID: <459340.rc2508213912@nixpkgs.nixlore.dev>
In-Reply-To: <459340.rc2508154054@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev> <459340.rc2508154054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340#discussion_r2508213912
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

Oh but apparently `pytest-lsp` was added to nixpkgs after `packaging` was added as a dependency, so maybe it's not actually required?
