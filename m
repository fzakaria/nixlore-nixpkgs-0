From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Tue, 09 Dec 2025 14:24:45 +0000
Message-ID: <444137.rc2602894494@nixpkgs.nixlore.dev>
In-Reply-To: <444137.patch.6c19e12a2171@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev> <444137.patch.6c19e12a2171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#discussion_r2602894494
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/librepods.nix b/nixos/modules/programs/librepods.nix
> @@ -0,0 +1,49 @@
> [...]
> +        example = lib.literalExpression ''
> +          with pkgs; [ gnomeExtensions.appindicator ]
> +        '';
> +        description = ''
> +          Extra packages to be installed system wide.
> +          If you are on GNOME you could add `gnomeExtensions.appindicator` to use the tray icon.
> +        '';
> +      };

Unrelated to module functionality.
