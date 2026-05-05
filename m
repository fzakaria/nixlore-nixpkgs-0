From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Tue, 05 May 2026 13:51:25 +0000
Message-ID: <513691.rc3188952056@nixpkgs.nixlore.dev>
In-Reply-To: <513691.patch.9d745e58222d@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev> <513691.patch.9d745e58222d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#discussion_r3188952056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calligraplan/package.nix b/pkgs/by-name/ca/calligraplan/package.nix
> @@ -2,53 +2,57 @@
> [...]
> -    libsForQt5.kio
> -    libsForQt5.knotifications
> -    libsForQt5.kparts
> -    libsForQt5.kinit
> -    libsForQt5.kdiagram
> -    libsForQt5.qt5.qtx11extras
> +    qt6.qtbase
> +    kdePackages.karchive

We could use with here
