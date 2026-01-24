From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{langchain*,langgraph*}: upgrades and fixes for python 3.14
Date: Sat, 24 Jan 2026 22:41:36 +0000
Message-ID: <483453.rc2724676806@nixpkgs.nixlore.dev>
In-Reply-To: <483453.rc2724660760@nixpkgs.nixlore.dev>
References: <483453@nixpkgs.nixlore.dev> <483453.rc2724660760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483453#discussion_r2724676806
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
> @@ -44,35 +44,38 @@ buildPythonPackage rec {
> [...]
>    ];
>  
>    dependencies = [
>      httpx
>      langchain-core
> -    pytest-asyncio_0
> +    numpy
> +    pytest-asyncio # was _0

Done
