From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{langchain*,langgraph*}: upgrades and fixes for python 3.14
Date: Sat, 24 Jan 2026 22:41:31 +0000
Message-ID: <483453.rc2724676760@nixpkgs.nixlore.dev>
In-Reply-To: <483453.rc2724660452@nixpkgs.nixlore.dev>
References: <483453@nixpkgs.nixlore.dev> <483453.rc2724660452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483453#discussion_r2724676760
X-GitHub-Login: sarahec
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

Done
