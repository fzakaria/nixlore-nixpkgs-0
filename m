From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-ocamllex: init
Date: Mon, 30 Mar 2026 21:07:25 +0000
Message-ID: <504295.rc3012209496@nixpkgs.nixlore.dev>
In-Reply-To: <504295.patch.a9b57c69f314@nixpkgs.nixlore.dev>
References: <504295@nixpkgs.nixlore.dev> <504295.patch.a9b57c69f314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504295#discussion_r3012209496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
> @@ -1583,6 +1583,15 @@
>      };
>    };
>  
> +  menhir = {
> +    version = "0.4.0";
> +    url = "github:Kerl13/tree-sitter-menhir";

That repo seems to be unmaintained.
