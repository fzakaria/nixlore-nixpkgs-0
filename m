From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Tue, 23 Apr 2024 09:31:26 +0000
Message-ID: <306159.rc1575948882@nixpkgs.nixlore.dev>
In-Reply-To: <306159.patch.9e58d98b5e8b@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.patch.9e58d98b5e8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1575948882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/swhkd.nix b/nixos/modules/services/wayland/swhkd.nix
> @@ -0,0 +1,28 @@
> [...]
> +  options.services.swhkd = {
> +    enable = mkEnableOption (lib.mdDoc "simple wayland hotkey daemon");
> +    package = mkPackageOption pkgs "swhkd" {};
> +    installManpages = mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      description = "install swhkd manual pages";
> +    };

```suggestion

```
 man pages are being disabled by setting documentation.man.enable to false
