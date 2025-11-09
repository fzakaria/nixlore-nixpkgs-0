From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-pkcs11: 0.9.0 -> 0.9.1
Date: Sun, 09 Nov 2025 03:21:10 +0000
Message-ID: <455347.rc2507579446@nixpkgs.nixlore.dev>
In-Reply-To: <455347.patch.8c2d3efebd80@nixpkgs.nixlore.dev>
References: <455347@nixpkgs.nixlore.dev> <455347.patch.8c2d3efebd80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455347#discussion_r2507579446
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
> -    sha256 = "sha256-8KLc/jNpYAsuRaiRVD9m5rQWW6u1EG1yf9fwwXRk4Qc=";
> +    sha256 = "sha256-3OfX7PlVyH8X8oJs0DpmZp0xbWzdahVXOvgnKwCDrPo=";

```suggestion
    hash = "sha256-3OfX7PlVyH8X8oJs0DpmZp0xbWzdahVXOvgnKwCDrPo=";
```
