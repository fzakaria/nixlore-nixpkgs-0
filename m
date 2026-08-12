From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/emptty: init module
Date: Wed, 12 Aug 2026 06:37:38 +0000
Message-ID: <537820.rc3764133152@nixpkgs.nixlore.dev>
In-Reply-To: <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
References: <537820@nixpkgs.nixlore.dev> <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537820#discussion_r3764133152
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
> @@ -0,0 +1,111 @@
> [...]
> +          ""
> +      ) settings}
> +    '';
> +in
> +{
> +  options = {
> +    services.displayManager.emptty = {
> +      enable = lib.mkEnableOption "emptty as the display manager";

Note that you should probably also register the module in the default of `services.xserver.displayManager.lightdm.enable` in `nixos/modules/services/x11/xserver.nix`
