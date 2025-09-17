From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vo1ded-panel: init at 1.0.0
Date: Wed, 17 Sep 2025 19:44:29 +0000
Message-ID: <443840.rc2356596213@nixpkgs.nixlore.dev>
In-Reply-To: <443840.patch.dfcffff83333@nixpkgs.nixlore.dev>
References: <443840@nixpkgs.nixlore.dev> <443840.patch.dfcffff83333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443840#discussion_r2356596213
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vo1ded-panel/package.nix b/pkgs/by-name/vo/vo1ded-panel/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  wrapGAppsHook3,
> +  wrapGAppsHook4,
> +}:
> +let
> +  bundle = import ../../ag/ags/bundle.nix {
> +    inherit lib ags astal dart-sass fzf gjs gnused gobject-introspection gtk3 gtk4-layer-shell stdenvNoCC wrapGAppsHook3 wrapGAppsHook4;
> +  };
> +in bundle {

No need to reimport it. 
```suggestion
ags.bundle {
```
