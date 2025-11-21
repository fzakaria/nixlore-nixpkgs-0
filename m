From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 18:20:40 +0000
Message-ID: <461021.rc2550613909@nixpkgs.nixlore.dev>
In-Reply-To: <461021.patch.1364042d4886@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.patch.1364042d4886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2550613909
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-store-mongodb/default.nix b/pkgs/development/python-modules/langgraph-store-mongodb/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  # dependencies
> +  langgraph-checkpoint,
> +  langchain-mongodb,
> +
> +  # tests
> +  pytest-asyncio,
> +  pytestCheckHook,


```suggestion
```
