From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/xscreensaver: init
Date: Fri, 12 Dec 2025 09:30:03 +0000
Message-ID: <462242.rc2613542416@nixpkgs.nixlore.dev>
In-Reply-To: <462242.rc2560519551@nixpkgs.nixlore.dev>
References: <462242@nixpkgs.nixlore.dev> <462242.rc2560519551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462242#discussion_r2613542416
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xscreensaver/sonar.nix b/nixos/modules/programs/xscreensaver/sonar.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +
> +let
> +  cfg = config.programs.xscreensaver.sonar;
> +  globalCfg = config.programs.xscreensaver;

No, this is still intended to be worded as globalCfg, same as the SCION modules where you have a global config, and then choose which thing inside of it to enable, in case we are to package other xscreensaver programs that require system level config.
