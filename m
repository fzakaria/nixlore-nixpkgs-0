From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlparams: init at 6.2.0
Date: Wed, 17 Jun 2026 19:49:31 +0000
Message-ID: <532393.rc3431019937@nixpkgs.nixlore.dev>
In-Reply-To: <532393.patch.1baaebca9486@nixpkgs.nixlore.dev>
References: <532393@nixpkgs.nixlore.dev> <532393.patch.1baaebca9486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532393#discussion_r3431019937
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlparams/default.nix b/pkgs/development/python-modules/sqlparams/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "sqlparams" ];
> +
> +  meta = {
> +    description = "Convert DB API 2.0 named/numeric parameter styles to the style a driver supports";
> +    homepage = "https://github.com/cpburnz/python-sql-parameters";
> +    changelog = "https://github.com/cpburnz/python-sql-parameters/blob/v${version}/CHANGES.rst";

```suggestion
    changelog = "https://github.com/cpburnz/python-sql-parameters/blob/${finalAttrs.src.tag}/CHANGES.rst";
```
if you use src from github
