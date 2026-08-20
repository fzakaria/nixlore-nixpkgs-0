From: "Lunitur" <Lunitur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Thu, 20 Aug 2026 01:22:16 +0000
Message-ID: <544393.rc3817938974@nixpkgs.nixlore.dev>
In-Reply-To: <544393.rc3817345336@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.rc3817345336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3817938974
X-GitHub-Login: Lunitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,180 @@
> [...]
> +              command = [ "''${lib.getExe config.programs.steam.package}" "steam://open/bigpicture" ];
> +            }
> +          ];
> +          application_scanner = [
> +            {
> +              type = "steam";
> +              library = "$HOME/.local/share/Steam";
> +              command = [ pkgs.steam "-bigpicture" "steam://rungameid/{game_id}" ];

You are right it's not needed. "steam" is enough as long as user add it to available packages which is recommended option anyway.
