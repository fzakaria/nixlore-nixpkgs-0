From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: synchronize config sync yamls from src into drupal state dir
Date: Thu, 09 Apr 2026 22:16:55 +0000
Message-ID: <508427.rc3060956989@nixpkgs.nixlore.dev>
In-Reply-To: <508427.rc3060821870@nixpkgs.nixlore.dev>
References: <508427@nixpkgs.nixlore.dev> <508427.rc3060821870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508427#discussion_r3060956989
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -81,6 +88,27 @@ let
>        '';
>      });
>  
> +  configSync =
> +    hostName: cfg:
> +    if builtins.stringLength cfg.configRoot > 0 then

Ooh, good ideas. Yeah, that would be better than this solution.
