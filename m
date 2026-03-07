From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Sat, 07 Mar 2026 11:15:25 +0000
Message-ID: <497516.rc2899533288@nixpkgs.nixlore.dev>
In-Reply-To: <497516.rc2899523870@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.rc2899523870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r2899533288
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
> @@ -0,0 +1,86 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

btw https://github.com/NixOS/nixpkgs/issues/208242 for the issue addressing this
