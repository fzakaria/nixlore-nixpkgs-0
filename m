From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Thu, 08 Oct 2026 04:22:25 +0000
Message-ID: <564353.rc4214612611@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4214612611
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fnllm/default.nix b/pkgs/development/python-modules/fnllm/default.nix
> @@ -38,7 +39,7 @@ buildPythonPackage (finalAttrs: {
>  
>    dependencies = [
>      aiolimiter
> -    httpx
> +    httpx2

```suggestion
    httpx
```
https://github.com/microsoft/essex-toolkit/blob/fnllm-v0.4.1/python/fnllm/pyproject.toml#L16
