From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: list-generations showing wrong "Build-date" after nix store optimise
Date: Fri, 22 Aug 2025 02:46:06 +0000
Message-ID: <435555.c3212848326@nixpkgs.nixlore.dev>
In-Reply-To: <435555@nixpkgs.nixlore.dev>
References: <435555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435555#issuecomment-3212848326
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the same as the old code. `list-generations` never used `nix-env` for the dates.

https://github.com/NixOS/nixpkgs/blob/f937f8ecd1c70efd7e9f90ba13dfb400cf559de4/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L741

https://github.com/NixOS/nixpkgs/blob/f937f8ecd1c70efd7e9f90ba13dfb400cf559de4/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py#L422-L424
