From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Wed, 03 Jun 2026 14:49:30 +0000
Message-ID: <515904.rc3349478907@nixpkgs.nixlore.dev>
In-Reply-To: <515904.patch.79d83d9b68d5@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.patch.79d83d9b68d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3349478907
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,308 @@
> [...]
> +  lib,
> +  config,
> +  pkgs,
> +  ...
> +}:
> +let
> +  # List of subnets that aren't routable on the public internet.
> +  # https://en.wikipedia.org/wiki/List_of_reserved_IP_addresses

I would prefer official links e.g. https://www.iana.org/assignments/iana-ipv4-special-registry/iana-ipv4-special-registry.xhtml
