From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.markdown-it-py: 3.0.0 -> 4.0.0
Date: Thu, 28 Aug 2025 20:28:31 +0000
Message-ID: <433943.rc2308465340@nixpkgs.nixlore.dev>
In-Reply-To: <433943.patch.3cf6c0a3e85e@nixpkgs.nixlore.dev>
References: <433943@nixpkgs.nixlore.dev> <433943.patch.3cf6c0a3e85e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433943#discussion_r2308465340
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -26,16 +26,16 @@
>  
>  buildPythonPackage rec {
>    pname = "markdown-it-py";
> -  version = "3.0.0";
> +  version = "4.0.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
and replace `nativeBuildInputs` with `build-system`, etc.
