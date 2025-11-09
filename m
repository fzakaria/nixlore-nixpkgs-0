From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyhanko: 0.25.3 -> 0.31.0
Date: Sun, 09 Nov 2025 03:28:44 +0000
Message-ID: <459577.rc2507582301@nixpkgs.nixlore.dev>
In-Reply-To: <459577.patch.3af6539795d2@nixpkgs.nixlore.dev>
References: <459577@nixpkgs.nixlore.dev> <459577.patch.3af6539795d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459577#discussion_r2507582301
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhanko-certvalidator/default.nix b/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
> @@ -48,11 +57,17 @@ buildPythonPackage rec {
> [...]
> +    ];
> +  };
> +
>    meta = with lib; {
>      description = "Python library for validating X.509 certificates and paths";
>      homepage = "https://github.com/MatthiasValvekens/certvalidator";
> -    changelog = "https://github.com/MatthiasValvekens/certvalidator/blob/v${version}/changelog.md";
> +    changelog = "https://github.com/MatthiasValvekens/pyhank/blob/pyhanko-certvalidator/v${version}/docs/changelog.rst#pyhanko-certvalidator";

```suggestion
    changelog = "https://github.com/MatthiasValvekens/pyhanko/blob/${src.tag}/docs/changelog.rst#pyhanko-certvalidator";
```
