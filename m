From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.shiny: 1.4.0 -> 1.5.0
Date: Sun, 16 Nov 2025 16:14:40 +0000
Message-ID: <462093.rc2532056942@nixpkgs.nixlore.dev>
In-Reply-To: <462093.patch.9ee6854ce0b4@nixpkgs.nixlore.dev>
References: <462093@nixpkgs.nixlore.dev> <462093.patch.9ee6854ce0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462093#discussion_r2532056942
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chatlas/default.nix b/pkgs/development/python-modules/chatlas/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +    "tests/test_provider_google.py"
> +    "tests/test_provider_openai.py"
> +    "tests/test_provider_snowflake.py"
> +    "tests/test_register_tool_models.py"
> +  ];
> +
> +  disabledTests = [
> +    # Failed: async def functions are not natively supported.

add pytest-asyncio
