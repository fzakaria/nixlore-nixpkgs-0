From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Wed, 18 Feb 2026 22:21:29 +0000
Message-ID: <485482.rc2824738440@nixpkgs.nixlore.dev>
In-Reply-To: <485482.patch.0cb26dfee792@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.patch.0cb26dfee792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r2824738440
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/error-helper/default.nix b/pkgs/development/python-modules/error-helper/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  # Package has no tests
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "error_helper" ];
> +
> +  meta = {
> +    description = "Minimalistic python module to print colorful messages ";

```suggestion
    description = "Minimalistic python module to print colorful messages";
```
