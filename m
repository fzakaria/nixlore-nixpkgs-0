From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemorosa: init at 0.3.0
Date: Tue, 14 Oct 2025 09:41:59 +0000
Message-ID: <451915.rc2428544323@nixpkgs.nixlore.dev>
In-Reply-To: <451915.patch.fdb77670d937@nixpkgs.nixlore.dev>
References: <451915@nixpkgs.nixlore.dev> <451915.patch.fdb77670d937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451915#discussion_r2428544323
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18706,18 +18708,20 @@ self: super: with self; {
> [...]
> +            name: value:
> +              !(builtins.elem name [
> +                "tree-sitter-go-template"
> +                "tree-sitter-sql"
> +                "tree-sitter-templ"
> +              ])
> +          )
> +          pkgs.tree-sitter.builtGrammars

Oops.
