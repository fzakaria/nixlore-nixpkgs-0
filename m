From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tdarr: init module
Date: Wed, 04 Mar 2026 01:23:26 +0000
Message-ID: <495417.rc2881311604@nixpkgs.nixlore.dev>
In-Reply-To: <495417.rc2881132811@nixpkgs.nixlore.dev>
References: <495417@nixpkgs.nixlore.dev> <495417.rc2881132811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495417#discussion_r2881311604
X-GitHub-Login: Mistyttm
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

Would you be able to explain the reason for unsigned over just plain int here? Something I'd like to understand for myself.
