From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter-grammers.tree-sitter-phpdoc: add phpdoc
Date: Tue, 27 Jan 2026 16:57:24 +0000
Message-ID: <484248.rc2732968867@nixpkgs.nixlore.dev>
In-Reply-To: <484248@nixpkgs.nixlore.dev>
References: <484248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484248#discussion_r2732968867
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/README.md b/pkgs/development/tools/parsing/tree-sitter/grammars/README.md
> @@ -42,7 +42,7 @@ This will expand to an element in `pkgs.tree-sitter.grammars` at build time:
>  
>  Each entry is passed to [buildGrammar](../build-grammar.nix), which in turn populates `pkgs.tree-sitter-grammars`.
>  
> -Attempt to build the new grammar: `nix-build -A tree-sitter-grammars.tree-sitter-latex`.
> +Attempt to build the new grammar: `nix-build -A tree-sitter-grammars.tree-sitter-latex` (or `nix build ".#tree-sitter-grammars.tree-sitter-latex` when using flakes).

flakes are not supported "officially' and the precision is quite basic so remove it.
