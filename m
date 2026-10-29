From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hyprland: 0.56.2 -> 0.57.0
Date: Thu, 29 Oct 2026 00:04:57 +0000
Message-ID: <580006.rc4407374549@nixpkgs.nixlore.dev>
In-Reply-To: <580006.patch.869020e71eca@nixpkgs.nixlore.dev>
References: <580006@nixpkgs.nixlore.dev> <580006.patch.869020e71eca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580006#discussion_r4407374549
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1251,6 +1251,7 @@ mapAliases {
>    hydraAntLogger = warnAlias "'hydraAntLogger' has been renamed to 'hydra-ant-logger'" hydra-ant-logger; # Added 2026-02-08
>    hyena = throw "'hyena' has been removed, as it is archived upstream and relies on gtk2"; # Added 2026-07-28
>    hyprfreeze = warnAlias "'hyprfreeze' has been renamed to 'wl-freeze'" wl-freeze; # Added 2026-04-10
> +  hyprland-qtutils = warnAlias "'hyprland-qtutils' has been archived upstream and replaced by 'hyprland-guiutils'" hyprland-guiutils; # Added 2026-10-28

I think we should throw here, cause hyprland-guiutils is a breaking replacement
