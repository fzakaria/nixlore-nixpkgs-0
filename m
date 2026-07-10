From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Fri, 10 Jul 2026 17:57:29 +0000
Message-ID: <526624.rc3560987346@nixpkgs.nixlore.dev>
In-Reply-To: <526624.rc3560720159@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev> <526624.rc3560720159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#discussion_r3560987346
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +let
> +  cfg = config.services.oo7;
> +in
> +{

Thanks! I just added the meta field and inherited the oo7 fields
