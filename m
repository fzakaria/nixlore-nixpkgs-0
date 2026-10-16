From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Fri, 16 Oct 2026 11:49:00 +0000
Message-ID: <567684.rc4294331350@nixpkgs.nixlore.dev>
In-Reply-To: <567684.patch.48d874f86878@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev> <567684.patch.48d874f86878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#discussion_r4294331350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
> @@ -51,6 +82,94 @@ buildPythonPackage (finalAttrs: {
> [...]
> +      # hf-xet is x86_64/aarch64-only upstream
> +      huggingface-hub
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64) [ hf-xet ];
> +    logfire = [ logfire ] ++ logfire.optional-dependencies.httpx;
> +    mcp = [ fastmcp-slim ] ++ fastmcp-slim.optional-dependencies.client;
> +    mcp-tasks = [
> +      # fastmcp-tasks is not packaged yet (requires FastMCP 4)

it is now

nvm, it is soon 😂
