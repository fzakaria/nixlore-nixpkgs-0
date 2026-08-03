From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 03 Aug 2026 21:13:24 +0000
Message-ID: <546306.rc3707720605@nixpkgs.nixlore.dev>
In-Reply-To: <546306.patch.03592ade9afc@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.patch.03592ade9afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3707720605
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e2b/default.nix b/pkgs/development/python-modules/e2b/default.nix
> @@ -4,60 +4,91 @@
> [...]
> +  pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "e2b";
> -  version = "1.5.1";
> +  version = "2.36.0";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
