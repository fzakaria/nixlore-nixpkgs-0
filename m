From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] python2Packages: nuke down to 4 packages
Date: Wed, 14 Jan 2026 18:52:35 +0000
Message-ID: <479971.rc2691645943@nixpkgs.nixlore.dev>
In-Reply-To: <479971.rc2691598850@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev> <479971.rc2691598850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971#discussion_r2691645943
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

> I dont think people as been setting python2 alias for previous removals, which is why i didn't bother here (e.g. #204400). Do you think it would be needed?

Haha if @dotlambda didn't add removal aliases, then I think this should be good to go :). Let's give them a day or two to reply.
