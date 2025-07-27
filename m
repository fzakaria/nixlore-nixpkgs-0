From: "e-v-o-l-v-e" <e-v-o-l-v-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/local-content-share: init module
Date: Sun, 27 Jul 2025 19:14:41 +0000
Message-ID: <426887.rc2234105141@nixpkgs.nixlore.dev>
In-Reply-To: <426887.rc2234093872@nixpkgs.nixlore.dev>
References: <426887@nixpkgs.nixlore.dev> <426887.rc2234093872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426887#discussion_r2234105141
X-GitHub-Login: e-v-o-l-v-e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/local-content-share.nix b/nixos/modules/services/misc/local-content-share.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pkgs,
> +  lib,
> +  config,
> +  ...
> +}:
> +
> +with lib;
> +

oh okay, i actually took that from another module, i'll prefix it
