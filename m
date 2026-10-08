From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Thu, 08 Oct 2026 04:34:30 +0000
Message-ID: <564353.rc4214709765@nixpkgs.nixlore.dev>
In-Reply-To: <564353.patch.b745875580cb@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.patch.b745875580cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4214709765
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
> @@ -27,14 +30,20 @@ buildPythonPackage (finalAttrs: {
> [...]
>  
> +  pythonRelaxDeps = [
> +    "openai"
> +  ];
> +
>    dependencies = [
>      griffelib
> +    httpx2

```suggestion
```
It's not in https://github.com/openai/openai-agents-python/blob/v0.18.1/pyproject.toml#L9-L17.
