From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Fri, 10 Apr 2026 08:25:33 +0000
Message-ID: <508503.rc3063061744@nixpkgs.nixlore.dev>
In-Reply-To: <508503.patch.8a2b787de887@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.patch.8a2b787de887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3063061744
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -196,6 +196,46 @@ def from_parsed_args_groups(cls, args_groups: dict[str, Namespace]) -> Self:
>          )
>  
>  
> +@dataclass
> +class NixOsRebuildArgs:

NixOSRebuildArgs.
