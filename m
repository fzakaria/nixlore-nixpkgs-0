From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: use generic installation script on loongarch64
Date: Sun, 20 Jul 2025 17:41:50 +0000
Message-ID: <426834.rc2217899024@nixpkgs.nixlore.dev>
In-Reply-To: <426834.rc2217668627@nixpkgs.nixlore.dev>
References: <426834@nixpkgs.nixlore.dev> <426834.rc2217668627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426834#discussion_r2217899024
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -246,6 +246,23 @@ lib.makeOverridable (
> [...]
> +                && stdenv.hostPlatform.isLoongArch64
> +              )
> +              (
> +                (fetchpatch {
> +                  url = "https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/patch/?id=75cffd392bfabc30ee88836887ea5439ec3b8089";
> +                  hash = "sha256-CtalygmqI9yk4JnXdSTqUBjA//7vTgKTHQ/64Ylb1RQ=";
> +                })
> +              )

I've just emailed the authors of the patch about this.
