From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sat, 25 Apr 2026 20:45:56 +0000
Message-ID: <480196.rc3142546337@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.ca8f12e88326@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.ca8f12e88326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3142546337
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1493,13 +1511,15 @@ mapAliases {
> [...]
>    node2nix = throw "node2nix has been removed because it was only used to maintain the now-removed nodePackages set. Use the newer builders in nixpkgs instead, such as buildNpmPackage"; # Added 2026-03-03
>    nodePackages = throw "nodePackages has been removed. Many packages are now available at the top level (e.g. `pkgs.package-name`). Check on https://search.nixos.org to see if the package is still available."; # Added 2026-03-03
>    nodePackages_latest = throw "nodePackages has been removed. Many packages are now available at the top level (e.g. `pkgs.package-name`). Check on https://search.nixos.org to see if the package is still available."; # Added 2026-03-03
>    nofi = throw "'nofi' has been removed due to being archived upstream."; # Added 2026-01-16
>    nomacs-qt6 = nomacs; # Added 2025-08-30
>    norouter = throw "norouter has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-29
>    notary = throw "'notary' has been removed due to being archived upstream. Consider using 'notation' instead."; # Added 2025-11-13
> +  notepadqq = throw "'notepadqq' has been removed due to upstream stopping maintainence in 2023."; # Added 2026-02-10

maintenance*
