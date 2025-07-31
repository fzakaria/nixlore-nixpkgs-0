From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ast-grep-py: init at 0.39.1
Date: Thu, 31 Jul 2025 02:15:22 +0000
Message-ID: <429708.rc2244200293@nixpkgs.nixlore.dev>
In-Reply-To: <429708.patch.58ca74af3549@nixpkgs.nixlore.dev>
References: <429708@nixpkgs.nixlore.dev> <429708.patch.58ca74af3549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429708#discussion_r2244200293
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ast-grep-py/default.nix b/pkgs/development/python-modules/ast-grep-py/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    nativeCheckInputs = [ pytestCheckHook ];
> +
> +    pythonImportsCheck = [ "ast_grep_py" ];
> +
> +    passthru.updateScript = nix-update-script { };
> +
> +    meta = {
> +      description = "Structural Search and Rewrite code at large scale using precise AST pattern.";

```suggestion
      description = "Structural Search and Rewrite code at large scale using precise AST pattern";
```
