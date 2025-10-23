From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbit: init at 0.1.5, nixos/nixbit: init module
Date: Thu, 23 Oct 2025 11:42:24 +0000
Message-ID: <454801.rc2454837732@nixpkgs.nixlore.dev>
In-Reply-To: <454801.patch.61d3a758fc7c@nixpkgs.nixlore.dev>
References: <454801@nixpkgs.nixlore.dev> <454801.patch.61d3a758fc7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454801#discussion_r2454837732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nixbit.nix b/nixos/modules/programs/nixbit.nix
> @@ -0,0 +1,53 @@
> [...]
> +  options.programs.nixbit = {
> +    enable = mkEnableOption "Nixbit configuration";
> +
> +    package = mkPackageOption pkgs "nixbit" { };
> +
> +    repository = mkOption {
> +      type = types.str;
> +      default = "";

Does it work without this? Otherwise I would not set a default at all
