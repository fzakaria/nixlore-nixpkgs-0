From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] grantlee: migrate to pkgs/by-name
Date: Sun, 31 May 2026 14:45:29 +0000
Message-ID: <526364.rc3330381832@nixpkgs.nixlore.dev>
In-Reply-To: <526364.patch.be6da99b16b9@nixpkgs.nixlore.dev>
References: <526364@nixpkgs.nixlore.dev> <526364.patch.be6da99b16b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526364#discussion_r3330381832
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -74,7 +74,7 @@ makeScopeWithSplicing' {
>  
>          qgpgme = callPackage ../development/libraries/qgpgme { };
>  
> -        grantlee = callPackage ../development/libraries/grantlee/5 { };
> +        grantlee = pkgs.grantlee;

I think you've covered all bases @wegank so I think it is ok.
