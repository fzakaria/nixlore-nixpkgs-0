From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Thu, 20 Nov 2025 12:26:03 +0000
Message-ID: <461021.rc2545852980@nixpkgs.nixlore.dev>
In-Reply-To: <461021.patch.6a4665cac71d@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.patch.6a4665cac71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2545852980
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    freezegun
> +    langchain-core
> +    langchain-openai
> +    langchain-tests
> +    langchain-text-splitters
> +    lark
> +    numpy
> +    pandas

```suggestion
    numpy
    packaging
    pandas
```

Listed in `pyproject.toml` and in case it gets dropped as a transitive dependency.
