From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter-grammers.tree-sitter-phpdoc: add phpdoc
Date: Tue, 27 Jan 2026 16:57:43 +0000
Message-ID: <484248.rc2732970107@nixpkgs.nixlore.dev>
In-Reply-To: <484248.patch.a7024c093b39@nixpkgs.nixlore.dev>
References: <484248@nixpkgs.nixlore.dev> <484248.patch.a7024c093b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484248#discussion_r2732970107
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
> @@ -727,6 +727,15 @@
> [...]
>    };
>  
> +  phpdoc = {
> +    version = "0.1.8";
> +    url = "github:claytonrcarter/tree-sitter-phpdoc";
> +    hash = "sha256-X+ElKI0ZMLCmxEanKsDRL/1KzGZfBrG7zITsT+jSrtQ=";
> +    meta = {
> +      license = lib.licenses.mit;

please add yourself as maintainer as well.
