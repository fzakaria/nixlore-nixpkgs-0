From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: drop version 3.9
Date: Sun, 21 Sep 2025 19:39:35 +0000
Message-ID: <444993.rc2366364713@nixpkgs.nixlore.dev>
In-Reply-To: <444993.patch.9a9ff611c4ce@nixpkgs.nixlore.dev>
References: <444993@nixpkgs.nixlore.dev> <444993.patch.9a9ff611c4ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444993#discussion_r2366364713
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -989,7 +989,7 @@ mapAliases {
>    gdmd = throw "gdmd has been removed from Nixpkgs, as it depends on GDC which was removed"; # Added 2025-08-08
>    gdome2 = throw "'gdome2' has been removed from nixpkgs, as it is umaintained and obsolete"; # Added 2024-12-29
>    geocode-glib = throw "'geocode-glib' has been removed, as it was unused and used outdated libraries"; # Added 2025-04-16
> -  geos_3_11 = throw "geos_3_11 has been removed from nixpkgs. Please use a more recent 'geos' instead."; # Added 2024-11-29

The old alias should be kept as well.
