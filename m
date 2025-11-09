From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyhanko: 0.25.3 -> 0.31.0
Date: Sun, 09 Nov 2025 03:27:33 +0000
Message-ID: <459577.rc2507581883@nixpkgs.nixlore.dev>
In-Reply-To: <459577.patch.3af6539795d2@nixpkgs.nixlore.dev>
References: <459577@nixpkgs.nixlore.dev> <459577.patch.3af6539795d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459577#discussion_r2507581883
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhanko-certvalidator/default.nix b/pkgs/development/python-modules/pyhanko-certvalidator/default.nix
> @@ -48,11 +57,17 @@ buildPythonPackage rec {
> [...]
> +    extraArgs = [
> +      "--version-regex=pyhanko-certvalidator/v(\\d+.\\d+.\\d+)"
> +    ];
> +  };
> +
>    meta = with lib; {
>      description = "Python library for validating X.509 certificates and paths";
>      homepage = "https://github.com/MatthiasValvekens/certvalidator";

```suggestion
    homepage = "https://github.com/MatthiasValvekens/pyHanko/tree/master/pkgs/pyhanko-certvalidator";
```
