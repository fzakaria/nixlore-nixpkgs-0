From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 26 Aug 2026 15:00:20 +0000
Message-ID: <547171.rc3864084640@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821060322@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821060322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3864084640
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
> @@ -0,0 +1,153 @@
> [...]
> +                            "out",
> +                            out_dir,
> +                            "--setenv",
> +                            "prompts",
> +                            prompt_in_dir,
> +                            binary,
> +                        ],
> +                        capture_output=not args.verbose,

As I said under another comment, the generator code should be trusted (otherwise it might produce predetermined secrets already known by a 3rd party and whatnot), so I think this is a non-issue. It's up to the person writing the generator to ensure this doesn't happen.
