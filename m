From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iroh-relay: Add module
Date: Sat, 29 Aug 2026 12:59:48 +0000
Message-ID: <532322.rc3886640228@nixpkgs.nixlore.dev>
In-Reply-To: <532322.patch.5960eb6d4932@nixpkgs.nixlore.dev>
References: <532322@nixpkgs.nixlore.dev> <532322.patch.5960eb6d4932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532322#discussion_r3886640228
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iroh-relay.nix b/nixos/modules/services/networking/iroh-relay.nix
> @@ -0,0 +1,119 @@
> [...]
> +  options.services.iroh-relay = {
> +    enable = lib.mkEnableOption "iroh-relay";
> +
> +    package = lib.mkPackageOption pkgs "iroh-relay" { };
> +
> +    settings = {
> +      dev_mode = lib.mkOption {
> +        type = lib.types.bool;

A bunch of these options probably need descriptions for the nixos manual to accept them.
