From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python3Packages.{langchain,langgraph}*: bump to 1.0.x; bump anthropic, google-ai-generative-language, instructor, jiter, openai, and openai-agents
Date: Tue, 28 Oct 2025 17:47:00 +0000
Message-ID: <455030.rc2470506989@nixpkgs.nixlore.dev>
In-Reply-To: <455030.rc2469050670@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev> <455030.rc2469050670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030#discussion_r2470506989
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
> @@ -92,6 +96,8 @@ buildPythonPackage rec {
>      # Test require network access
>      "tests/api_resources"
>      "tests/lib/test_bedrock.py"
> +    # TODO remove once inline-snapshot >= 0.28 is available

It's looking for an import that was introduced in inline-snapshot 0.28. That update is in staging already while master is at 0.24. I was testing against master before moving this to staging. I could drop this now.
