From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-ocamllex: init
Date: Wed, 08 Apr 2026 01:25:55 +0000
Message-ID: <504295.rc3048721959@nixpkgs.nixlore.dev>
In-Reply-To: <504295.rc3012209496@nixpkgs.nixlore.dev>
References: <504295@nixpkgs.nixlore.dev> <504295.rc3012209496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504295#discussion_r3048721959
X-GitHub-Login: tomfitzhenry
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

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package says:

> Before adding a new package, please consider the following questions:
> ...
> 
> * Is the software actively maintained upstream?
>
> ...
> If any of these questions' answer is no, then you should probably not add the package.

Part of the reason for this is the costs of maintenance, e.g. if it has old dependencies that we are trying to remove.

I realise this isn't ideal for users that want to use the package, especially for tree-sitter grammars that are a bit harder to just hack onto your system. :/
