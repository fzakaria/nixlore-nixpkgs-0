From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cups3: Init Module and Packages
Date: Fri, 03 Jul 2026 09:04:06 +0000
Message-ID: <537916.rc3518758061@nixpkgs.nixlore.dev>
In-Reply-To: <537916.patch.48f35bd90d3a@nixpkgs.nixlore.dev>
References: <537916@nixpkgs.nixlore.dev> <537916.patch.48f35bd90d3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537916#discussion_r3518758061
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-v3.nix b/nixos/modules/services/printing/cups-v3.nix
> @@ -0,0 +1,542 @@
> [...]
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.cups-v3;

Why are we calling this cups-v3 instead of cups3 (the naming scheme we currently use)?
