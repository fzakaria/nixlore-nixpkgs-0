From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 16:31:35 +0000
Message-ID: <535307.rc3476008228@nixpkgs.nixlore.dev>
In-Reply-To: <535307.patch.026e7e0afc5c@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.patch.026e7e0afc5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3476008228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freescout.nix b/nixos/modules/services/web-apps/freescout.nix
> @@ -0,0 +1,494 @@
> [...]
> +in
> +{
> +  options.services.freescout = with lib; {
> +    enable = mkEnableOption "FreeScout helpdesk application";
> +
> +    package = mkPackageOption pkgs "freescout" { };
> +
> +    phpPackage = mkOption {

Not sure we should have this option even
