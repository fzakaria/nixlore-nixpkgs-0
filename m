From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ast-grep-py: init at 0.39.1
Date: Fri, 01 Aug 2025 03:45:35 +0000
Message-ID: <429708.rc2246834365@nixpkgs.nixlore.dev>
In-Reply-To: <429708.patch.58ca74af3549@nixpkgs.nixlore.dev>
References: <429708@nixpkgs.nixlore.dev> <429708.patch.58ca74af3549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429708#discussion_r2246834365
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ast-grep-py/default.nix b/pkgs/development/python-modules/ast-grep-py/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    nativeCheckInputs = [ pytestCheckHook ];
> +
> +    pythonImportsCheck = [ "ast_grep_py" ];
> +
> +    passthru.updateScript = nix-update-script { };
> +
> +    meta = {
> +      description = "Structural Search and Rewrite code at large scale using precise AST pattern";

`inherit (ast-grep.meta) description homepage changelog license`
