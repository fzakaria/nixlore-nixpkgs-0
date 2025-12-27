From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: document toCommandLine
Date: Sat, 27 Dec 2025 13:46:34 +0000
Message-ID: <474557.rc2649145623@nixpkgs.nixlore.dev>
In-Reply-To: <474557.patch.436548e51815@nixpkgs.nixlore.dev>
References: <474557@nixpkgs.nixlore.dev> <474557.patch.436548e51815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474557#discussion_r2649145623
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -238,29 +241,85 @@
> [...]
> +
> +      Empty attribute names are rejected.
> +
> +    # Semantics
> +
> +    - `null` values are always omitted.
> +    - If `explicitBool` is `false`, `false` is omitted and `true` emits only
> +      the option flag.

Ditto. This is already explained in greater detail above.
