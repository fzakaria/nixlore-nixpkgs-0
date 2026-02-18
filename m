From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avogadro2: 1.102.1 -> 1.103.0
Date: Wed, 18 Feb 2026 12:40:12 +0000
Message-ID: <491734.rc2822130714@nixpkgs.nixlore.dev>
In-Reply-To: <491734.rc2821894021@nixpkgs.nixlore.dev>
References: <491734@nixpkgs.nixlore.dev> <491734.rc2821894021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491734#discussion_r2822130714
X-GitHub-Login: sheepforce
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

Yeah I'm also not sure. From the manual it looks to me like I'm supposed to directly use `qt6`, see [here](https://nixos.org/manual/nixpkgs/stable/#sec-language-qt)
