From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.litellm: 1.102.1 -> 1.106.2
Date: Thu, 22 Oct 2026 00:29:07 +0000
Message-ID: <568832.rc4343366938@nixpkgs.nixlore.dev>
In-Reply-To: <568832.patch.405f2cdd66fd@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev> <568832.patch.405f2cdd66fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832#discussion_r4343366938
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-ai-contentsafety/default.nix b/pkgs/development/python-modules/azure-ai-contentsafety/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "azure-ai-contentsafety";
> +  version = "1.0.0";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion
```
That's the default for `buildPythonPackage` and `buildPythonApplication`.
