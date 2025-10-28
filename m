From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python3Packages.{langchain,langgraph}*: bump to 1.0.x; bump anthropic, google-ai-generative-language, instructor, jiter, openai, and openai-agents
Date: Tue, 28 Oct 2025 18:27:33 +0000
Message-ID: <455030.rc2470635486@nixpkgs.nixlore.dev>
In-Reply-To: <455030.rc2469036293@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev> <455030.rc2469036293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030#discussion_r2470635486
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
> @@ -64,6 +73,13 @@ buildPythonPackage rec {
>  
>    enabledTestPaths = [ "tests/unit_tests" ];
>  
> +  disabledTestPaths = [
> +    # ModuleNotFoundError: No module named 'langchain.retrievers'
> +    # Likely indicates an incompatibility with langchain 1.0

Removed this update and will track their 1.0-compatible release.
