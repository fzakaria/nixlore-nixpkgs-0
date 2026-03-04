From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tdarr: init module
Date: Wed, 04 Mar 2026 00:14:24 +0000
Message-ID: <495417.rc2881132811@nixpkgs.nixlore.dev>
In-Reply-To: <495417.patch.e2f3c268656a@nixpkgs.nixlore.dev>
References: <495417@nixpkgs.nixlore.dev> <495417.patch.e2f3c268656a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495417#discussion_r2881132811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr/node.nix b/nixos/modules/services/misc/tdarr/node.nix
> @@ -0,0 +1,237 @@
> [...]
> +              };
> +              healthcheckGPU = lib.mkOption {
> +                type = lib.types.int;
> +                default = 0;
> +                description = "Number of GPU healthcheck workers. Can be overridden in the web UI.";
> +              };
> +              healthcheckCPU = lib.mkOption {
> +                type = lib.types.int;

Those can probably also be unsigned
