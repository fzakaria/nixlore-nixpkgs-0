From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] python2Packages: nuke down to 4 packages
Date: Wed, 14 Jan 2026 18:36:51 +0000
Message-ID: <479971.rc2691598850@nixpkgs.nixlore.dev>
In-Reply-To: <479971.patch.d9e4a7913e6c@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev> <479971.patch.d9e4a7913e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971#discussion_r2691598850
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
> @@ -47,14 +47,6 @@ with super;
> [...]
>  
> -  pycairo = callPackage ../development/python2-modules/pycairo {
> -    inherit (pkgs.buildPackages) meson;
> -  };
> -
> -  pygobject2 = callPackage ../development/python2-modules/pygobject { };
> -
> -  pygtk = callPackage ../development/python2-modules/pygtk { };

Aliases?
