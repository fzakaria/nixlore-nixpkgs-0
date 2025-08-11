From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: Add IEEE longdouble format
Date: Mon, 11 Aug 2025 14:01:45 +0000
Message-ID: <432809.rc2266875491@nixpkgs.nixlore.dev>
In-Reply-To: <432809.patch.7425ef5eef9a@nixpkgs.nixlore.dev>
References: <432809@nixpkgs.nixlore.dev> <432809.patch.7425ef5eef9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432809#discussion_r2266875491
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -926,6 +926,32 @@ rec {
> [...]
> +      "mips" = "IEEE_DOUBLE_BE";
> +      "mips64" = "IEEE_QUAD_BE";
> +      "mips64el" = "IEEE_QUAD_LE";
> +      "mipsel" = "IEEE_DOUBLE_LE";
> +      "powerpc64" = "IEEE_QUAD_BE"; # on modern Linux (POWER9+)
> +      "powerpc64le" = "IEEE_QUAD_LE"; # recent distros switched to IEEE quad
> +      "riscv32" = "IEEE_DOUBLE_LE";
> +      "riscv64" = "IEEE_QUAD_LE"; # if quad ext enabled; otherwise double

Do we define our expectations for RISC‐V extensions anywhere?
