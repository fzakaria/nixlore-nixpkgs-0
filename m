From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/lix: init
Date: Tue, 23 Sep 2025 08:17:03 +0000
Message-ID: <445223.rc2371537266@nixpkgs.nixlore.dev>
In-Reply-To: <445223.patch.120df33acc69@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev> <445223.patch.120df33acc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223#discussion_r2371537266
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/lix.nix b/nixos/modules/config/lix.nix
> @@ -0,0 +1,74 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    nix.package = cfg.packages.lix;
> +
> +    nixpkgs.overlays = [
> +      (self: scope: {

Not a review, but why this specific naming convention?
