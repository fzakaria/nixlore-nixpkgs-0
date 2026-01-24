From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{langchain*,langgraph*}: upgrades and fixes for python 3.14
Date: Sat, 24 Jan 2026 22:19:06 +0000
Message-ID: <483453.rc2724660452@nixpkgs.nixlore.dev>
In-Reply-To: <483453.patch.760296fce49b@nixpkgs.nixlore.dev>
References: <483453@nixpkgs.nixlore.dev> <483453.patch.760296fce49b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483453#discussion_r2724660452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
> @@ -9,20 +9,20 @@
>    # dependencies
>    httpx,
>    langchain-core,
> -  syrupy,
> -  pytest-benchmark,
> -  pytest-codspeed,
> +  numpy,
> +  pytest-asyncio, # was _0

```suggestion
  pytest-asyncio,
```
