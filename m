From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Thu, 08 Oct 2026 04:33:27 +0000
Message-ID: <564353.rc4214700787@nixpkgs.nixlore.dev>
In-Reply-To: <564353.patch.8b1148c76c81@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.patch.8b1148c76c81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4214700787
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llmx/default.nix b/pkgs/development/python-modules/llmx/default.nix
> @@ -34,14 +38,15 @@ buildPythonPackage rec {
> [...]
> -    openai
> -    tiktoken
> -    diskcache
>      cohere
> +    diskcache
>      google-auth
> -    typer
> +    httpx2

```suggestion
```
It's not in https://github.com/victordibia/llmx/blob/b0af8d1819488302019628b7c8d31bdb5051b366/pyproject.toml#L21-L31.
