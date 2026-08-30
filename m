From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ha-linky, nixos/ha-linky: init at 1.8.0
Date: Sun, 30 Aug 2026 01:56:39 +0000
Message-ID: <535785.rc3888211622@nixpkgs.nixlore.dev>
In-Reply-To: <535785.patch.e619ea3c7d42@nixpkgs.nixlore.dev>
References: <535785@nixpkgs.nixlore.dev> <535785.patch.e619ea3c7d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535785#discussion_r3888211622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/ha-linky.nix b/nixos/modules/services/home-automation/ha-linky.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  cfg = config.services.ha-linky;
> +  format = pkgs.formats.json { };
> +in
> +
> +{
> +  options.services.ha-linky = {
> +    enable = mkEnableOption "A Home Assistant app to sync Energy dashboards with your Linky smart meter";

```suggestion
    enable = mkEnableOption "Linky, an Home Assistant app to sync Energy dashboards with your Linky smart meter";
```
