From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jxscout: init at 0.9.4
Date: Sat, 21 Feb 2026 11:14:00 +0000
Message-ID: <490238.rc2836094584@nixpkgs.nixlore.dev>
In-Reply-To: <490238.patch.3690c3a96967@nixpkgs.nixlore.dev>
References: <490238@nixpkgs.nixlore.dev> <490238.patch.3690c3a96967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490238#discussion_r2836094584
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jx/jxscout/package.nix b/pkgs/by-name/jx/jxscout/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  prettier,
> +  bun,
> +  nodejs,
> +}:
> +
> +buildGoModule rec {
> +  pname = "jxscout";
> +  version = "0.9.4";

Consider using finalAttrs instead of rec: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
