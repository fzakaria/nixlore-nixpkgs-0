From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papra: init at 26.2.2, nixos/papra: init
Date: Mon, 02 Feb 2026 00:03:10 +0000
Message-ID: <485134.rc2752147025@nixpkgs.nixlore.dev>
In-Reply-To: <485134.patch.ed235bc82584@nixpkgs.nixlore.dev>
References: <485134@nixpkgs.nixlore.dev> <485134.patch.ed235bc82584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485134#discussion_r2752147025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
> @@ -0,0 +1,74 @@
> [...]
> +    DATABASE_URL = "file:/var/lib/papra/db.sqlite";
> +    DOCUMENT_STORAGE_FILESYSTEM_ROOT = "/var/lib/papra/local-documents";
> +  };
> +in
> +{
> +  options = {
> +    services.papra = {
> +      enable = lib.mkOption {

Please use mkEnableOption
