From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.litellm: 1.102.1 -> 1.106.2
Date: Thu, 22 Oct 2026 00:29:39 +0000
Message-ID: <568832.rc4343369796@nixpkgs.nixlore.dev>
In-Reply-To: <568832.patch.10b26007398d@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev> <568832.patch.10b26007398d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832#discussion_r4343369796
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
> @@ -58,23 +67,27 @@
> [...]
> +buildPythonPackage (finalAttrs: {
>    pname = "litellm";
> -  version = "1.102.1";
> +  version = "1.106.2";
>    pyproject = true;
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion
```
