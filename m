From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avogadro2: 1.102.1 -> 1.103.0
Date: Wed, 18 Feb 2026 11:46:38 +0000
Message-ID: <491734.rc2821894021@nixpkgs.nixlore.dev>
In-Reply-To: <491734.patch.862770f386b1@nixpkgs.nixlore.dev>
References: <491734@nixpkgs.nixlore.dev> <491734.patch.862770f386b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491734#discussion_r2821894021
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2693,7 +2693,7 @@ with pkgs;
>  
>    jl = haskellPackages.jl;
>  
> -  jkqtplotter = libsForQt5.callPackage ../development/libraries/jkqtplotter { };
> +  jkqtplotter = callPackage ../development/libraries/jkqtplotter { };

I haven't followed the change to Qt6, but shouldn't this be: `qt6Packages.callPackage`?
