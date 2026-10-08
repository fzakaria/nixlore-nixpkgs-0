From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Thu, 08 Oct 2026 04:29:24 +0000
Message-ID: <564353.rc4214669640@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4214669640
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
> @@ -104,7 +104,7 @@ buildPythonPackage rec {
>      boto3
>      click
>      fastuuid
> -    httpx
> +    httpx2

```suggestion
    httpx
```
https://github.com/BerriAI/litellm/blob/v1.102.1/pyproject.toml#L18
