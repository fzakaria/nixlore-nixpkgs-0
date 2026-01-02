From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: several fixes
Date: Fri, 02 Jan 2026 18:30:35 +0000
Message-ID: <475389.rc2658210318@nixpkgs.nixlore.dev>
In-Reply-To: <475389@nixpkgs.nixlore.dev>
References: <475389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475389#discussion_r2658210318
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -14,37 +14,45 @@
> [...]
>    inline-snapshot,
> +  lupa,
>    psutil,
>    pytest-asyncio,
>    pytest-httpx,
>    pytestCheckHook,
> +
> +  pytest-timeout,

```suggestion
  pytest-timeout,
  pytestCheckHook,
```
