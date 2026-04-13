From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Mon, 13 Apr 2026 09:06:44 +0000
Message-ID: <508503.rc3071931901@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3071895173@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3071895173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3071931901
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -196,6 +196,46 @@ def from_parsed_args_groups(cls, args_groups: dict[str, Namespace]) -> Self:
> [...]
> +    action: Action | None
> +
> +    # Deprecated options
> +    install_grub: bool
> +    use_remote_sudo: bool
> +    no_ssh_tty: bool
> +    fast: bool
> +    no_build_nix: bool

And yes, this is basically an reimplementation of Pydantic.
