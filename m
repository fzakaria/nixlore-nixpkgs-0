From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: init at 2.8.0
Date: Thu, 05 Feb 2026 18:46:50 +0000
Message-ID: <486589.rc2770619929@nixpkgs.nixlore.dev>
In-Reply-To: <486589.rc2769148303@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev> <486589.rc2769148303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589#discussion_r2770619929
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildGoModule,
> +  fetchFromCodeberg,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "forgejo-mcp";
> +  version = "2.8.0";

Just realised I have the same issue.
