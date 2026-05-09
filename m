From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/using/configuration: document NIXPKGS_CONFIG lookup order
Date: Sat, 09 May 2026 13:12:20 +0000
Message-ID: <515272.rc3213189732@nixpkgs.nixlore.dev>
In-Reply-To: <515272.patch.39f064f0e367@nixpkgs.nixlore.dev>
References: <515272@nixpkgs.nixlore.dev> <515272.patch.39f064f0e367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515272#discussion_r3213189732
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -31,6 +31,22 @@ Unfree software is not tested or built in Nixpkgs continuous integration, and th
> [...]
> +2.  `~/.config/nixpkgs/config.nix`.
> +3.  `~/.nixpkgs/config.nix` (legacy).
> +4.  Empty configuration.
> +
> +On NixOS, `NIXPKGS_CONFIG` points to `/etc/nix/nixpkgs-config.nix` system-wide.
> +Drop a file there to apply configuration to `nix-env`, `nix-shell`, and other user-level commands.
> +NixOS does not create this file.
> +The [`nixpkgs.config`](https://nixos.org/manual/nixos/stable/options#opt-nixpkgs.config) option only affects the system evaluation.

What do you mean by this? I was a bit confused first, maybe something like.

> The nixpkgs.config option of NixOS does not affect nix-env, nix-shell, or other user-level commands.

system evaluation is jargon, where i need more context first.
