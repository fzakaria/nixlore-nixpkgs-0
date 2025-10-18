From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aioasuswrt: 1.4.0 -> 1.5.0
Date: Sat, 18 Oct 2025 02:44:43 +0000
Message-ID: <447103.rc2441535875@nixpkgs.nixlore.dev>
In-Reply-To: <447103.patch.271adc4df7d7@nixpkgs.nixlore.dev>
References: <447103@nixpkgs.nixlore.dev> <447103.patch.271adc4df7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447103#discussion_r2441535875
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioasuswrt/default.nix b/pkgs/development/python-modules/aioasuswrt/default.nix
> @@ -7,22 +7,19 @@
> [...]
> -  pythonOlder,
>    setuptools,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "aioasuswrt";
> -  version = "1.4.0";
> +  version = "1.5.0";

```suggestion
  version = "1.5.1";
```
