From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: init at 2.8.0
Date: Wed, 04 Feb 2026 19:29:33 +0000
Message-ID: <486589.rc2765656606@nixpkgs.nixlore.dev>
In-Reply-To: <486589.rc2765480737@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev> <486589.rc2765480737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589#discussion_r2765656606
X-GitHub-Login: malikwirin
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

I know its atypical and I think about it.
But I kinds prefer not repeating myself
