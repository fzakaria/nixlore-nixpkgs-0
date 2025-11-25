From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/xscreensaver: init
Date: Tue, 25 Nov 2025 15:50:43 +0000
Message-ID: <462242.rc2560519958@nixpkgs.nixlore.dev>
In-Reply-To: <462242.patch.ba19c819cf11@nixpkgs.nixlore.dev>
References: <462242@nixpkgs.nixlore.dev> <462242.patch.ba19c819cf11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462242#discussion_r2560519958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xscreensaver/sonar.nix b/nixos/modules/programs/xscreensaver/sonar.nix
> @@ -0,0 +1,30 @@
> [...]
> +  cfg = config.programs.xscreensaver.sonar;
> +  globalCfg = config.programs.xscreensaver;
> +in
> +{
> +  options.programs.xscreensaver.sonar = {
> +    enable = lib.mkEnableOption "xscreensaver";
> +  };
> +  config = lib.mkIf cfg.enable {

```suggestion
  config = lib.mkIf cfg.sonar.enable {
```
