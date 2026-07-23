From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Thu, 23 Jul 2026 15:37:37 +0000
Message-ID: <544393.rc3639405003@nixpkgs.nixlore.dev>
In-Reply-To: <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3639405003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,180 @@
> [...]
> +      example = lib.literalExpression ''
> +        {
> +          name = "my-desktop";
> +          address = "0.0.0.0";
> +          application = [
> +            {
> +              title = "Steam";
> +              command = [ "''${lib.getExe pkgs.steam}" "steam://open/bigpicture" ];

```suggestion
              command = [ "''${lib.getExe config.programs.steam.package}" "steam://open/bigpicture" ];
```
