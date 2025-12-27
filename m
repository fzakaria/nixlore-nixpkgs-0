From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: document toCommandLine
Date: Sat, 27 Dec 2025 13:47:27 +0000
Message-ID: <474557.rc2649145945@nixpkgs.nixlore.dev>
In-Reply-To: <474557.patch.436548e51815@nixpkgs.nixlore.dev>
References: <474557@nixpkgs.nixlore.dev> <474557.patch.436548e51815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474557#discussion_r2649145945
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -238,29 +241,85 @@
> [...]
> +    - `null` values are always omitted.
> +    - If `explicitBool` is `false`, `false` is omitted and `true` emits only
> +      the option flag.
> +    - If `explicitBool` is `true`, booleans are formatted using `formatArg`.
> +    - If `sep` is `null`, options and arguments are emitted as two separate
> +      arguments.
> +    - If `sep` is a string, options and arguments are concatenated into a
> +      single argument, with the separator in between.

Also redundant.
