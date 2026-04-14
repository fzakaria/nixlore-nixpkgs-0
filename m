From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Tue, 14 Apr 2026 17:47:07 +0000
Message-ID: <508503.rc3081376532@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3072018916@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3072018916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3081376532
X-GitHub-Login: limwa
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

Yeah, agreed!
