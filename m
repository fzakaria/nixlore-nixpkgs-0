From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Wed, 08 Apr 2026 12:01:26 +0000
Message-ID: <498887.rc3051164984@nixpkgs.nixlore.dev>
In-Reply-To: <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev> <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#discussion_r3051164984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atuin.nix b/nixos/modules/programs/atuin.nix
> @@ -0,0 +1,234 @@
> [...]
> +
> +    package = mkPackageOption pkgs "atuin" { };
> +
> +    enableBashIntegration = mkEnableOption "Bash integration";
> +
> +    enableZshIntegration = mkEnableOption "Zsh integration";
> +
> +    enableFishIntegration = mkEnableOption "Fish integration";

Should we default those to programs.{bash,fish,zsh}?
