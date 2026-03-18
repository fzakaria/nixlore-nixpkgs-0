From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Wed, 18 Mar 2026 20:56:11 +0000
Message-ID: <495256.rc2956211224@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc2911981130@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc2911981130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2956211224
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Whether to open the firewall for the specified port.";
> +    };
> +
> +    environment = lib.mkOption {

still feel free to rename this from `environment` to `settings` (which is the naming convention according to the RFC). it doesnt matter how the various env variables are called or how they are supplied to the daemon
