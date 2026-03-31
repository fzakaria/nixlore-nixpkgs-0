From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-ocamllex: init
Date: Tue, 31 Mar 2026 22:01:01 +0000
Message-ID: <504295.rc3018650257@nixpkgs.nixlore.dev>
In-Reply-To: <504295.rc3012209496@nixpkgs.nixlore.dev>
References: <504295@nixpkgs.nixlore.dev> <504295.rc3012209496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504295#discussion_r3018650257
X-GitHub-Login: leungbk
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

It's up to you if you don't want to merge it. I have confirmed that it works with Emacs' `neocaml-menhir-mode`.
