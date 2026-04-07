From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Tue, 07 Apr 2026 06:59:03 +0000
Message-ID: <500971.rc3043346429@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3041548667@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3041548667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3043346429
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/test_nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/test_nix_required_mounts.py
> @@ -0,0 +1,205 @@
> [...]
> +    ss = lambda unsorted_paths: sorted(map(str, unsorted_paths))
> +
> +    assert ss(
> +        discover_reachable_paths(
> +            [root / "c", root / "f"], follow_symlinks=True
> +        )
> +    ) == ss(
> +        # fmt: off

Can you please clarify your request to me or is this only a comment?
