From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{langchain*,langgraph*}: upgrades and fixes for python 3.14
Date: Sat, 24 Jan 2026 22:41:52 +0000
Message-ID: <483453.rc2724676942@nixpkgs.nixlore.dev>
In-Reply-To: <483453.rc2724662512@nixpkgs.nixlore.dev>
References: <483453@nixpkgs.nixlore.dev> <483453.rc2724662512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483453#discussion_r2724676942
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
> @@ -74,37 +73,38 @@ buildPythonPackage rec {
> [...]
>    nativeCheckInputs = [
> -    blockbuster
> -    freezegun
> -    httpx
> -    lark
>      langchain-tests
> -    pandas
> +    # langchain-openai -- causes recursion error

Done
