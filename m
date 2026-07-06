From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-pkcs11: 0.9.3 -> 0.9.4
Date: Mon, 06 Jul 2026 01:08:40 +0000
Message-ID: <509720.rc3525989895@nixpkgs.nixlore.dev>
In-Reply-To: <509720.patch.4b5231a6ba83@nixpkgs.nixlore.dev>
References: <509720@nixpkgs.nixlore.dev> <509720.patch.4b5231a6ba83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509720#discussion_r3525989895
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-pkcs11/default.nix b/pkgs/development/python-modules/python-pkcs11/default.nix
> @@ -9,14 +9,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "danni";
>      repo = "python-pkcs11";
>      tag = "v${version}";
> -    sha256 = "sha256-ursQHwyTUz4kCg66+Rnvo8bI3fzA3k9FsmbnUvpq/aY=";
> +    sha256 = "sha256-9RVUtUe+Af5nTDaMeipdijLK4Un/SGRAQIztVKQZZzQ=";

```suggestion
    hash = "sha256-9RVUtUe+Af5nTDaMeipdijLK4Un/SGRAQIztVKQZZzQ=";
```
