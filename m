From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Sun, 21 Sep 2025 11:08:49 +0000
Message-ID: <440972.rc2366179383@nixpkgs.nixlore.dev>
In-Reply-To: <440972.patch.2df9acc5b797@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev> <440972.patch.2df9acc5b797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#discussion_r2366179383
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14181,8 +14181,6 @@ with pkgs;
>      ];
>    };
>  
> -  tibia = pkgsi686Linux.callPackage ../games/tibia { };

Deleting a package requires adding an alias
