From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Sat, 28 Mar 2026 14:27:59 +0000
Message-ID: <498942.rc3004890056@nixpkgs.nixlore.dev>
In-Reply-To: <498942.patch.3757b61622b8@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.patch.3757b61622b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r3004890056
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/shelfmark.nix b/nixos/modules/services/misc/shelfmark.nix
> @@ -0,0 +1,132 @@
> [...]
> +{
> +  options.services.shelfmark = {
> +
> +    enable = lib.mkEnableOption "Shelfmark, a self-hosted book and audiobook search and download interface";
> +
> +    package = lib.mkPackageOption pkgs "shelfmark" { };
> +
> +    dataDir = lib.mkOption {

It doesn't make much sense to have this configurable with `DynamyicUser`.
