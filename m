From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Mon, 31 Aug 2026 17:14:13 +0000
Message-ID: <558237.rc3896699877@nixpkgs.nixlore.dev>
In-Reply-To: <558237.patch.e2793c07ebec@nixpkgs.nixlore.dev>
References: <558237@nixpkgs.nixlore.dev> <558237.patch.e2793c07ebec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558237#discussion_r3896699877
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -68,6 +68,12 @@
>    "workspace-wallpapers@jonathan.aljl.eu" = "workspace-wallpapers";
>    "workspace-wallpapers@ero" = "workspace-wallpapers-2";
>  
> +  "power-menu@e6ad2020" = "power-menu";
> +  "power-menu@dodog.github.io" = "power-menu-2";
> +
> +  "system-monitor-panel@naimur" = "system-monitor-panel";
> +  "system-monitor-panel@gnome-shell-extensions" = "system-monitor-panel-2";

`power-menu@e6ad2020` and `system-monitor-panel@naimur` were there before, so the renames LGTM wrt attr stability.

However please keep these blocks of renames sorted by order of appearance in `collisions.json` as stated at the top of `extensionRenames.nix`.
