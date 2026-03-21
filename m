From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sat, 21 Mar 2026 15:46:11 +0000
Message-ID: <493229.rc2969729652@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2969475853@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2969475853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2969729652
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -4,6 +4,34 @@
> [...]
> +    configuration = ./configuration.nix;
> +  }
> +  ```
> +
> +  The default location of system.nix is `/etc/nixos/system.nix` and can be changed by setting the `<nixos-system>` search path.
> +  `nixos-rebuild` and `nixos-install` can now also load a system.nix file in the current directory (only if `--attr` is used) or from a directory specified with `--file`.
> +
> +  Note: before this change the default.nix file was used instead; this is still supported but we recommend to use system.nix to avoid confusion with files not containing NixOS configurations.

Ok, removed.
