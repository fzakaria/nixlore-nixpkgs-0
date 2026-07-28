From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Tue, 28 Jul 2026 18:53:26 +0000
Message-ID: <537429.rc3668365738@nixpkgs.nixlore.dev>
In-Reply-To: <537429.rc3668087253@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev> <537429.rc3668087253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#discussion_r3668365738
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/grammars/README.md b/pkgs/by-name/tr/tree-sitter/grammars/README.md
> @@ -165,10 +165,10 @@ builtins.attrValues pkgs.tree-sitter-grammars.derivations
>  ## Building WebAssembly Parsers
>  
>  `buildGrammar` builds a native `$out/parser`.
> -To build grammars as WebAssembly instead, use the `wasi32` cross package set, which installs `$out/parser.wasm`:
> +To build grammars as WebAssembly instead, use the `wasim32-wasip1` cross package set, which installs `$out/parser.wasm`:

Poor Wasim has to be denied his chance at fame.
