From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dolibarr: support PostgreSQL + H2O
Date: Fri, 10 Oct 2025 11:09:56 +0000
Message-ID: <449173.rc2419485663@nixpkgs.nixlore.dev>
In-Reply-To: <449173.patch.9427b8aeda42@nixpkgs.nixlore.dev>
References: <449173@nixpkgs.nixlore.dev> <449173.patch.9427b8aeda42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449173#discussion_r2419485663
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -204,6 +222,29 @@ in
>        description = "Dolibarr settings, see <https://github.com/Dolibarr/dolibarr/blob/develop/htdocs/conf/conf.php.example> for details.";
>      };
> 
> +    h2o = mkOption {

Shouldn't we add en `enable` option instead of relying on `cfg.h2o != null`?
