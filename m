From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: print helpful error message
Date: Tue, 07 Apr 2026 11:29:39 +0000
Message-ID: <507565.rc3044677235@nixpkgs.nixlore.dev>
In-Reply-To: <507565.patch.2105d00c3414@nixpkgs.nixlore.dev>
References: <507565@nixpkgs.nixlore.dev> <507565.patch.2105d00c3414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507565#discussion_r3044677235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1476,8 +1476,8 @@ mapAliases {
>    nixStable = throw "'nixStable' has been renamed to/replaced by 'nixVersions.stable'"; # Converted to throw 2025-10-27
>    nm-tray = throw "'nm-tray' has been removed, as it only works with Plasma 5"; # Added 2025-08-30
>    node2nix = throw "node2nix has been removed because it was only used to maintain the now-removed nodePackages set. Use the newer builders in nixpkgs instead, such as buildNpmPackage"; # Added 2026-03-03
> -  nodePackages = throw "nodePackages has been removed because it was unmaintainable within nixpkgs"; # Added 2026-03-03
> -  nodePackages_latest = throw "nodePackages has been removed because it was unmaintainable within nixpkgs"; # Added 2026-03-03
> +  nodePackages = throw "nodePackages has been removed. Please use the top-level package instead. (i.e `pkgs.package-name` instead of `pkgs.nodePackages.package-name`)."; # Added 2026-03-03

We should suggest that not every package exists.
