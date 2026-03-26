From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Thu, 26 Mar 2026 22:14:46 +0000
Message-ID: <498942.rc2997937087@nixpkgs.nixlore.dev>
In-Reply-To: <498942.rc2997878401@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.rc2997878401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r2997937087
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/shelfmark.nix b/nixos/modules/services/misc/shelfmark.nix
> @@ -0,0 +1,147 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    services.shelfmark.environment = {
> +      CONFIG_DIR = cfg.dataDir;
> +      INGEST_DIR = cfg.ingestDir;
> +      ENABLE_LOGGING = lib.mkDefault "false";

Let's mention that in the option's description.
