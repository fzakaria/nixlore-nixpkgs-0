From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Fri, 16 Oct 2026 11:48:37 +0000
Message-ID: <567684.rc4294328880@nixpkgs.nixlore.dev>
In-Reply-To: <567684.patch.d1cf2c286f44@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev> <567684.patch.d1cf2c286f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#discussion_r4294328880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
> @@ -3,55 +3,77 @@
> [...]
> +      python-multipart
> +      textual
> +      textual-image
> +      textual-speedups
> +      textualeffects
> +      typer
> +      # pydantic-ai-slim and its extras, as required by oterm's pyproject.toml
> +      pydantic-ai-slim.optional-dependencies.anthropic

Those are lists and must be appended with ++
