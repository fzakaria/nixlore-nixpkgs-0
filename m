From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 19:25:30 +0000
Message-ID: <489208.rc2795068673@nixpkgs.nixlore.dev>
In-Reply-To: <489208.rc2792716052@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev> <489208.rc2792716052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#discussion_r2795068673
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -537,6 +537,18 @@ def get_generation_info(generation: Generation) -> GenerationJson:
> [...]
> +            "nix",
> +            *FLAKE_FLAGS,
> +            "store",
> +            "diff-closures",
> +            "/run/current-system",
> +            path_to_config
> +        ]
> +    )

> I want to name the parameters in a way that make it easier for the user to use it correctly. Either current/new or old/new or something similar. a/b is easy to mess up the order.

I suggested a/b because that's what is standard in diffs (ie output of `git diff`)

The current names are fine then?
