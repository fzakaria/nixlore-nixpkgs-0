From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Thu, 22 Oct 2026 07:12:18 +0000
Message-ID: <567684.rc4345507684@nixpkgs.nixlore.dev>
In-Reply-To: <567684.rc4342031585@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev> <567684.rc4342031585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#discussion_r4345507684
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
> @@ -51,6 +82,103 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    logfire = [
> +      logfire
> +      opentelemetry-instrumentation-httpx
> +    ]
> +    ++ logfire.optional-dependencies.httpx;
> +    mcp = [ fastmcp-slim ] ++ fastmcp-slim.optional-dependencies.client;
> +    mcp-tasks = [
> +      # fastmcp-tasks is not packaged yet (requires FastMCP 4)fastmcp-slim

damn :o
