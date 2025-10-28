From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python3Packages.{langchain,langgraph}*: bump to 1.0.x; bump anthropic, google-ai-generative-language, instructor, jiter, openai, and openai-agents
Date: Tue, 28 Oct 2025 18:18:35 +0000
Message-ID: <455030.rc2470599522@nixpkgs.nixlore.dev>
In-Reply-To: <455030.rc2469028641@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev> <455030.rc2469028641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030#discussion_r2470599522
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
> @@ -78,26 +80,15 @@ buildPythonPackage rec {
> [...]
> -    "test_openai_get_num_tokens"
> -  ];
> 
> -  disabledTestPaths = [
> -    # TODO recheck on next update. Langchain has been working on Pydantic errors.
> -    # ValidationError from pydantic
> -    "tests/unit_tests/chat_models/test_responses_stream.py"
> +    # TypeError: exceptions must be derived from Warning, not <class 'NoneType'>

Filed https://github.com/langchain-ai/langchain/issues/33705 and added a comment here.
