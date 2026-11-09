From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anthropic: 1.8.0 -> 2.3.0
Date: Mon, 09 Nov 2026 18:49:29 +0000
Message-ID: <575786.c6748492337@nixpkgs.nixlore.dev>
In-Reply-To: <575786@nixpkgs.nixlore.dev>
References: <575786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575786#issuecomment-6748492337
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We should disable the anthropic-related tests: https://github.com/PrefectHQ/fastmcp/blob/v3.4.7/fastmcp_slim/pyproject.toml#L67
>
> @sarahec Can you add a commit that does this?

We don't get that far:
> Running phase: installCheckPhase
> Traceback (most recent call last):
>   File "<stdin>", line 3, in <module>
>   File "/nix/store/6ggsfgszbqldsn3g167c6rfr4ii9zkb9-python3.14-fastmcp-slim-3.4.7/lib/python3.14/site-packages/fastmcp/tools/__init__.py", line 3, in <module>
>     from .function_tool import FunctionTool, tool
>   File "/nix/store/6ggsfgszbqldsn3g167c6rfr4ii9zkb9-python3.14-fastmcp-slim-3.4.7/lib/python3.14/site-packages/fastmcp/tools/function_tool.py", line 27, in <module>
>     from mcp.shared.exceptions import McpError
> ImportError: cannot import name 'McpError' from 'mcp.shared.exceptions' (/nix/store/ndd35xl98jbv4rfk4zhspdda6l8yb5m7-python3.14-mcp-2.3.0/lib/python3.14/site-packages/mcp/shared/exceptions.py). Did you mean: 'MCPError'?
