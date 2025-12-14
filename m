From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages.{pscid,purescript-*,purs-tidy,pulp}: drop
Date: Sun, 14 Dec 2025 02:57:43 +0000
Message-ID: <470335.rc2616672365@nixpkgs.nixlore.dev>
In-Reply-To: <470335.rc2616073076@nixpkgs.nixlore.dev>
References: <470335@nixpkgs.nixlore.dev> <470335.rc2616073076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470335#discussion_r2616672365
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4818,12 +4828,8 @@ with pkgs;
> [...]
>  
> -  purescript-psa = nodePackages.purescript-psa;
> -
>    purenix = haskell.lib.compose.justStaticExecutables haskellPackages.purenix;
>  
> -  pulp = nodePackages.pulp;
> -
>    pscid = nodePackages.pscid;

Indeed!
