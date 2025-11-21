From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 17:59:28 +0000
Message-ID: <461021.rc2550561386@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2549597915@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2549597915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2550561386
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

Ah, yes I was looking in the wrong spot. Rechecked against `project.dependencies` and updated. Thank you.
