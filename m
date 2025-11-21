From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 12:24:31 +0000
Message-ID: <461021.rc2549597915@nixpkgs.nixlore.dev>
In-Reply-To: <461021.patch.59ae77c9e1a3@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.patch.59ae77c9e1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2549597915
X-GitHub-Login: thunze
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

A few of these need to go in `dependencies`. Please check https://github.com/langchain-ai/langchain-mongodb/blob/libs/langchain-mongodb/v0.8.0/libs/langchain-mongodb/pyproject.toml.
