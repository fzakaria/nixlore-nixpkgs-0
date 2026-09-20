From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordpass: remove
Date: Sun, 20 Sep 2026 09:01:42 +0000
Message-ID: <565126.rc4056576501@nixpkgs.nixlore.dev>
In-Reply-To: <565126.patch.65fe6e3a0308@nixpkgs.nixlore.dev>
References: <565126@nixpkgs.nixlore.dev> <565126.patch.65fe6e3a0308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565126#discussion_r4056576501
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1868,6 +1868,7 @@ mapAliases {
>    nodePackages_latest = throw "nodePackages has been removed. Many packages are now available at the top level (e.g. `pkgs.package-name`). Check on https://search.nixos.org to see if the package is still available."; # Added 2026-03-03
>    nofi = throw "'nofi' has been removed due to being archived upstream."; # Added 2026-01-16
>    nomacs-qt6 = nomacs; # Added 2025-08-30
> +  nordpass = throw "nordpass has been removed."; # Added 2026-09-19

Please add a reason
