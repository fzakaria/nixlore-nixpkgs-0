From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nemo-relay: init at 0.7.3
Date: Sun, 16 Aug 2026 13:36:51 +0000
Message-ID: <553322.rc3791868590@nixpkgs.nixlore.dev>
In-Reply-To: <553322.patch.c3e8a9ccb72f@nixpkgs.nixlore.dev>
References: <553322@nixpkgs.nixlore.dev> <553322.patch.c3e8a9ccb72f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553322#discussion_r3791868590
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nemo-relay/default.nix b/pkgs/development/python-modules/nemo-relay/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  langgraph-checkpoint,
> +  langsmith,
> +  opentelemetry-proto,
> +  pydantic,
> +  pytest-asyncio,
> +  pytestCheckHook,
> +  rustPlatform,
> +  typing-extensions,

```suggestion
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  rustPlatform,
  
  # optional-dependencies
  # langchain:
  langchain,
  langchain-core,
  langgraph,
  langgraph-checkpoint,
  langsmith,
  # deepagents:
  langchain-anthropic,
  # langchain-nvidia:
  aiohttp,
 
  # tests
  cacert,
  opentelemetry-proto,
  pydantic,
  pytest-asyncio,
  pytestCheckHook,
  typing-extensions,
```
