From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Mon, 13 Apr 2026 09:23:50 +0000
Message-ID: <508503.rc3072022092@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3072018916@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3072018916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3072022092
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -196,6 +196,46 @@ def from_parsed_args_groups(cls, args_groups: dict[str, Namespace]) -> Self:
> [...]
> +    file: str | None
> +    attr: str | None
> +    flake: str | bool | None
> +    install_bootloader: bool
> +    profile_name: str
> +    specialisation: str | None
> +    rollback: bool
> +    store_path: str | None

I assume most Validators will be complicated enough that generic rules right now doesn't make sense, but we may introduce a few ones in future.
