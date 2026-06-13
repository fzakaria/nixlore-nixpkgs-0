From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Sat, 13 Jun 2026 10:21:14 +0000
Message-ID: <515904.rc3407818221@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3349478907@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3349478907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3407818221
X-GitHub-Login: deade1e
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

Added them. Thanks for your contribution.
