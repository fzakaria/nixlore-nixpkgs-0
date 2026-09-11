From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 11 Sep 2026 12:49:37 +0000
Message-ID: <560431.rc3989266977@nixpkgs.nixlore.dev>
In-Reply-To: <560431@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r3989266977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -26,77 +43,57 @@ in
> [...]
> -            }
> -          ];
> -          application_scanner = [
> -            {
> -              type = "steam";
> -              library = "$HOME/.local/share/Steam";
> -              command = [ "steam" "-bigpicture" "steam://rungameid/{game_id}" ];
> +              command = [ "/run/current-system/sw/bin/steam" "steam://open/bigpicture" ];

You are sure this works?
