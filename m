From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Tue, 11 Aug 2026 15:41:08 +0000
Message-ID: <544393.rc3759424042@nixpkgs.nixlore.dev>
In-Reply-To: <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3759424042
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,176 @@
> [...]
> +              command = [ "''${lib.getExe config.programs.steam.package}" "steam://open/bigpicture" ];
> +            }
> +          ];
> +          application_scanner = [{
> +            type = "steam";
> +            library = "$HOME/.local/share/Steam";
> +            command = [pkgs.steam "-bigpicture" "steam://rungameid/{game_id}"];
> +          }];

Thanks for integrating this - should adapt it to the `application` entry in formatting etc though.
