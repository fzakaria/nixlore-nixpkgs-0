From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 17:02:32 +0000
Message-ID: <461021.rc2550423120@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2549597915@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2549597915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2550423120
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
> @@ -56,6 +63,13 @@ buildPythonPackage rec {
> [...]
>      langchain
> +    langchain-classic
> +    langchain-community
> +    langchain-ollama
> +    langchain-openai
> +    langchain-tests
> +    lark
> +    mongomock

No they don't. The langchain people are fairly loose in their `pyproject.toml` files -- `[dev]` encompasses test in this case. I've been maintaining across langchain and langgraph for a couple of years and understand their quirks.
