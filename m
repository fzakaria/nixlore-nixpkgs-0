From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 22 Jul 2025 17:30:57 +0000
Message-ID: <427460.rc2223318909@nixpkgs.nixlore.dev>
In-Reply-To: <427460.rc2223309274@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev> <427460.rc2223309274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#discussion_r2223318909
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -75,6 +75,30 @@ let
> [...]
>          };
> +
> +        # TODO: Upstream this into treefmt eventually?
> +        settings.formatter.markdown-code-runner = {
> +          # Remove shell script once this is solved:
> +          #   https://github.com/drupol/markdown-code-runner/issues/6
> +          # Remove sed step once this is solved:
> +          #   https://github.com/drupol/markdown-code-runner/issues/7

And in https://github.com/NixOS/nixpkgs/pull/427516
