From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] tree-sitter-grammars.tree-sitter-*: init various
Date: Tue, 14 Jul 2026 09:06:15 +0000
Message-ID: <540679.rc3577494405@nixpkgs.nixlore.dev>
In-Reply-To: <540679.patch.f4a773785c83@nixpkgs.nixlore.dev>
References: <540679@nixpkgs.nixlore.dev> <540679.patch.f4a773785c83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540679#discussion_r3577494405
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
> @@ -3087,6 +3445,13 @@
>      };
>    };
>  
> +  wikitext = {
> +    version = "0.1.3";
> +    url = "github:santhoshtr/tree-sitter-wikitext";

Redirects to wikimedia
```suggestion
    url = "github:wikimedia/tree-sitter-wikitext";
```
