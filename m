From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.litellm: 1.102.1 -> 1.106.2
Date: Fri, 16 Oct 2026 22:39:54 +0000
Message-ID: <568832.rc4299978677@nixpkgs.nixlore.dev>
In-Reply-To: <568832.patch.10b26007398d@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev> <568832.patch.10b26007398d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832#discussion_r4299978677
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
> @@ -127,10 +149,11 @@ buildPythonPackage rec {
> [...]
>        fastapi-sso
>        gunicorn
> +      httpx2
>        inquirerpy
>        # FIXME package litellm-enterprise
>        # FIXME package litellm-proxy-extras
> -      mcp
> +      mcp_2

```suggestion
      mcp
```
versioned attrs are not allowed in Python package dependencies
