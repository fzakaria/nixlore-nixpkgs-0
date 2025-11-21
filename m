From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 18:18:44 +0000
Message-ID: <461021.rc2550608631@nixpkgs.nixlore.dev>
In-Reply-To: <461021.patch.fc3a6f76fe0f@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.patch.fc3a6f76fe0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2550608631
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-checkpoint-mongodb/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-mongodb/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  # no pythonImportsCheck as this package does not provide any direct imports
> +  pythonImportsCheck = [ "langgraph.checkpoint.mongodb" ];
> +
> +  meta = {
> +    description = "Integrations between MongoDB, Atlas, LangChain, and LangGraph";
> +    homepage = "https://github.com/langchain-ai/langchain-mongodb/tree/main/libs/langgraph-checkpoint-mongodb";
> +    changelog = "https://github.com/langchain-ai/langchain-mongodb/releases/tag/libs/${src.tag}";


```suggestion
    changelog = "https://github.com/langchain-ai/langchain-mongodb/releases/tag/${src.tag}";
```
