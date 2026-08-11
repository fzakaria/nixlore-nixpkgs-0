From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {libappindicator,libdbusmenu,libindicator}-gtk2: drop
Date: Tue, 11 Aug 2026 02:29:32 +0000
Message-ID: <551259.rc3754847336@nixpkgs.nixlore.dev>
In-Reply-To: <551259.patch.c7404c923286@nixpkgs.nixlore.dev>
References: <551259@nixpkgs.nixlore.dev> <551259.patch.c7404c923286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551259#discussion_r3754847336
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5973,8 +5979,7 @@ with pkgs;
>      genPosixLockObjOnly = true;
>    };
>  
> -  libindicator-gtk2 = libindicator.override { gtkVersion = "2"; };
> -  libindicator-gtk3 = libindicator.override { gtkVersion = "3"; };
> +  libindicator-gtk3 = libindicator;

Same here
