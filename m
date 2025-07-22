From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 22 Jul 2025 19:53:24 +0000
Message-ID: <427460.rc2223701993@nixpkgs.nixlore.dev>
In-Reply-To: <427460.rc2223362065@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev> <427460.rc2223362065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#discussion_r2223701993
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -75,6 +75,30 @@ let
> [...]
> +          #   https://github.com/drupol/markdown-code-runner/issues/7
> +          command =
> +            let
> +              config = pkgs.writeText "markdown-code-runner-config" ''
> +                [presets.nixfmt]
> +                language = "nix"
> +                command = ["nixfmt"]
> +              '';

Yes, have that locally now, but still need to go through the syntax errors in the docs to fix them, before actually running nixfmt on them.
