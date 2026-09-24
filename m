From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlinkhub: provision writable state and add NixOS service
Date: Thu, 24 Sep 2026 23:33:04 +0000
Message-ID: <566538.rc4099527104@nixpkgs.nixlore.dev>
In-Reply-To: <566538.patch.50444b5b11c6@nixpkgs.nixlore.dev>
References: <566538@nixpkgs.nixlore.dev> <566538.patch.50444b5b11c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566538#discussion_r4099527104
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/openlinkhub.nix b/nixos/modules/services/hardware/openlinkhub.nix
> @@ -0,0 +1,40 @@
> [...]
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.services.openlinkhub;
> +in
> +{

suggestion (not blocking): add yourself as a module maintainer! (see [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer))
