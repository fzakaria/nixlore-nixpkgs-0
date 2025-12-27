From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: document toCommandLine
Date: Sat, 27 Dec 2025 13:45:49 +0000
Message-ID: <474557.rc2649145310@nixpkgs.nixlore.dev>
In-Reply-To: <474557.patch.436548e51815@nixpkgs.nixlore.dev>
References: <474557@nixpkgs.nixlore.dev> <474557.patch.436548e51815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474557#discussion_r2649145310
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -238,29 +241,85 @@
> [...]
> +      - list: each element is rendered as a separate occurrence of the option
> +      - any other value: rendered as a single option argument
> +
> +      Empty attribute names are rejected.
> +
> +    # Semantics
> +
> +    - `null` values are always omitted.

This seems redundant given that `- null: omitted entirely` is present just a few lines above?
