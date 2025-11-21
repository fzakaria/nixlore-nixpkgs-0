From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 17:48:57 +0000
Message-ID: <461021.rc2550536300@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2549597915@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2549597915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2550536300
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

Could you elaborate? I'm seeing imports of `langchain_classic`, `langchain_community` (which, interestingly, isn't in `pyproject.toml`), and `langchain_text_splitters` in non-testing code.

I was referring to `project.dependencies` btw, not `dependency-groups.dev`. Sorry if that was unclear.
