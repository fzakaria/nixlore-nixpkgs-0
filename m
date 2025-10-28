From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python3Packages.{langchain,langgraph}*: bump to 1.0.x; bump anthropic, google-ai-generative-language, instructor, jiter, openai, and openai-agents
Date: Tue, 28 Oct 2025 10:56:13 +0000
Message-ID: <455030.rc2469050670@nixpkgs.nixlore.dev>
In-Reply-To: <455030.patch.58f8ad8b06bf@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev> <455030.patch.58f8ad8b06bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030#discussion_r2469050670
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
> @@ -92,6 +96,8 @@ buildPythonPackage rec {
>      # Test require network access
>      "tests/api_resources"
>      "tests/lib/test_bedrock.py"
> +    # TODO remove once inline-snapshot >= 0.28 is available

What's failing that needs that version of that dependency? Can the relevant fix be backported (unless it's a feature that's missing in which case why is it depending on unreleased features)?
