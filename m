From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 22 Jul 2025 17:47:09 +0000
Message-ID: <427460.rc2223362065@nixpkgs.nixlore.dev>
In-Reply-To: <427460.patch.a7b3b2584a7b@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev> <427460.patch.a7b3b2584a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#discussion_r2223362065
X-GitHub-Login: drupol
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

Can't we use something like https://noogle.dev/f/pkgs/writers/writeTOML instead ?
