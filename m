From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymedio: drop
Date: Mon, 03 Aug 2026 09:49:31 +0000
Message-ID: <547338.rc3702898014@nixpkgs.nixlore.dev>
In-Reply-To: <547338.rc3702889952@nixpkgs.nixlore.dev>
References: <547338@nixpkgs.nixlore.dev> <547338.rc3702889952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547338#discussion_r3702898014
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15041,8 +15041,6 @@ self: super: with self; {
>  
>    pymediaroom = callPackage ../development/python-modules/pymediaroom { };
>  
> -  pymedio = callPackage ../development/python-modules/pymedio { };

Can possibly mention `dicom-numpy` or `simpleitk` as alternatives.
