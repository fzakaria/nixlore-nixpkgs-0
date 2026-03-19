From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Thu, 19 Mar 2026 01:37:51 +0000
Message-ID: <500971.rc2957224395@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2956700787@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2956700787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2957224395
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -2,13 +2,23 @@
> [...]
> +    Dict,
> +    List,
> +    Set,
> +    Tuple,
> +    TypeAlias,
> +    TypedDict,
> +    Iterable,
> +)

> should come from collections.abc, not typing

better ignored?
