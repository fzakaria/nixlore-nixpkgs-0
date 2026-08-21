From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossim: 2.12.0 -> 2.12.1-unstable-2026-07-24
Date: Fri, 21 Aug 2026 06:10:00 +0000
Message-ID: <548057.rc3827707389@nixpkgs.nixlore.dev>
In-Reply-To: <548057.patch.2c42a6a74fe8@nixpkgs.nixlore.dev>
References: <548057@nixpkgs.nixlore.dev> <548057.patch.2c42a6a74fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548057#discussion_r3827707389
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossim/package.nix b/pkgs/by-name/os/ossim/package.nix
> @@ -2,37 +2,37 @@
> [...]
> -    # Fixed build error gcc version 15.0.1
> -    (fetchpatch {
> -      url = "https://github.com/ossimlabs/ossim/commit/13b9fa9ae54f79a7e7728408de6246e00d38f399.patch";
> -      hash = "sha256-AKzOT+JurB/54gvzn2a5amw+uIupaNxssnEhc8CSfPM=";
> -    })
> +    # Fix incorrect (non-"ossim/"-prefixed) includes that a few files use,
> +    # inconsistent with the rest of the tree, causing them to fail to find headers.
> +    # https://github.com/ossimlabs/ossim/pull/357

This has been merged now. Should we pull the commit directly from the project, instead of duplicating it here?
