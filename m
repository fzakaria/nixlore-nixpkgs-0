From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 18:46:32 +0000
Message-ID: <461021.rc2550668450@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2550608631@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2550608631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2550668450
X-GitHub-Login: sarahec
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

Good catch! Thank you.
