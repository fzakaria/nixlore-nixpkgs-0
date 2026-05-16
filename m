From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Sat, 16 May 2026 19:25:43 +0000
Message-ID: <520061.rc3253343050@nixpkgs.nixlore.dev>
In-Reply-To: <520061.patch.7183ddefa5d1@nixpkgs.nixlore.dev>
References: <520061@nixpkgs.nixlore.dev> <520061.patch.7183ddefa5d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061#discussion_r3253343050
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -676,9 +676,50 @@ If you do need to create this sort of patch file, one way to do so is with git:
> [...]
> +We don't know how good everyone is at finding github PRs and issues. To show users we care about them.
> +Tell them what happened and what to do about it:
> +
> +```nix
> +# "[What happened]. [Optional migration instruction]"
> +# ->
> +throw
> +  "'pkgs.foolers.foo' has been removed. Use 'foo' from the top-level package set instead (pkgs.foo)." # Added 2026-03-29

This example would actually break the script, because it can’t handle multi‐line aliases 🫠
