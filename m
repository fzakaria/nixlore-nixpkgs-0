From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Mon, 16 Mar 2026 20:11:43 +0000
Message-ID: <493229.rc2942720373@nixpkgs.nixlore.dev>
In-Reply-To: <493229.patch.fadc273dd040@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.patch.fadc273dd040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2942720373
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -4,6 +4,37 @@
> [...]
> +  ```
> +
> +  The default location of system.nix is `/etc/nixos/system.nix` and can be changed by setting the `<nixos-system>` search path.
> +  If present, a system.nix file in the current directory will be used instead.
> +
> +  Note: before this change `nixos-rebuild` and `nixos-install` would load a default.nix file in the current directory.
> +  This file is now deprecated and support for it will be removed in the future.
> +  This was done to avoid confusion and prevent accidentally loading default.nix files that are unrelated to NixOS.

Can we remove those 2 lines?
