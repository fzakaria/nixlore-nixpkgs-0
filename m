From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Wed, 14 Oct 2026 16:49:01 +0000
Message-ID: <567684.rc4273686155@nixpkgs.nixlore.dev>
In-Reply-To: <567684.patch.d1cf2c286f44@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev> <567684.patch.d1cf2c286f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#discussion_r4273686155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
> @@ -3,55 +3,90 @@
> [...]
> +      pydantic-ai-harness
> +      # pydantic-ai-slim and its extras, as required by oterm's pyproject.toml
> +      pydantic-ai-slim
> +      anthropic
> +      boto3
> +      cohere
> +      ddgs
> +      # fastmcp-slim[client], imported by oterm.tools.mcp (client + keyring/filetree/memory backends)

Please add those using fastmcp-slim.optional-dependencies.client or pydantic-ai-slim.optional-dependencies.mcp. If those are missing or not up to date in the packages, please correct them.
