From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-tera: 0-unstable-2025-07-22 -> 0.1.0
Date: Thu, 18 Dec 2025 06:16:50 +0000
Message-ID: <471812.rc2629723298@nixpkgs.nixlore.dev>
In-Reply-To: <471812.rc2628874349@nixpkgs.nixlore.dev>
References: <471812@nixpkgs.nixlore.dev> <471812.rc2628874349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471812#discussion_r2629723298
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
> @@ -669,10 +669,10 @@
> [...]
>  
> -  tera = {
> -    version = "0-unstable-2025-07-22";
> -    url = "github:uncenter/tree-sitter-tera/692937d52c8dfd91ce0dde722b9b4febbc9bc712";
> -    hash = "sha256-3ZUark8lSH8mJwuLcvJPiQnE7+rlXstKkTPjvHzsE38=";
> +  tera = rec {
> +    version = "0.1.0";
> +    url = "github:uncenter/tree-sitter-tera/v${version}";

Thank you, fixed.
