From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dbus-cpp: 5.0.5 -> 5.0.6
Date: Sun, 07 Dec 2025 20:01:38 +0000
Message-ID: <468195.rc2596564087@nixpkgs.nixlore.dev>
In-Reply-To: <468195.rc2596355554@nixpkgs.nixlore.dev>
References: <468195@nixpkgs.nixlore.dev> <468195.rc2596355554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468195#discussion_r2596564087
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/trust-store/default.nix b/pkgs/desktops/lomiri/development/trust-store/default.nix
> @@ -5,9 +5,7 @@
>    fetchpatch,
>    gitUpdater,
>    testers,
> -  # dbus-cpp not compatible with Boost 1.87
> -  # https://gitlab.com/ubports/development/core/lib-cpp/dbus-cpp/-/issues/8
> -  boost186,
> +  boost,

Makes sense, also gets OfBorg to do the builds. Done.
