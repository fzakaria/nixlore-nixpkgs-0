From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/lix: init
Date: Tue, 23 Sep 2025 10:57:59 +0000
Message-ID: <445223.rc2371916619@nixpkgs.nixlore.dev>
In-Reply-To: <445223.rc2371537266@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev> <445223.rc2371537266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223#discussion_r2371916619
X-GitHub-Login: RaitoBezarius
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

This was mostly experimental while I was writing, it started in the lix package management code as a way to create a generic function but I was unable to lift it but I just copy pasted it here.
