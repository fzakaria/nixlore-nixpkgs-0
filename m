From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 19:22:51 +0000
Message-ID: <489208.rc2795056523@nixpkgs.nixlore.dev>
In-Reply-To: <489208.rc2792716052@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev> <489208.rc2792716052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#discussion_r2795056523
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

> Can you also add some tests for `diff_closures`?

very basic test added in https://github.com/NixOS/nixpkgs/pull/489208/changes/5d230871220a27b8ee7c5b18d9a285c4d0789779
