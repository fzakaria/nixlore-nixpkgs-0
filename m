From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: init at 2.8.0
Date: Wed, 04 Feb 2026 19:33:36 +0000
Message-ID: <486589.rc2765670689@nixpkgs.nixlore.dev>
In-Reply-To: <486589.rc2765480737@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev> <486589.rc2765480737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589#discussion_r2765670689
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchFromCodeberg,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (
> +  finalAttrs:
> +  let
> +    tag = "v${finalAttrs.version}";

I know but i would rather stick to the most used pattern in nixpkgs rather than making my own. But your choice, if you want to keep it put a random emoji on this comment.
