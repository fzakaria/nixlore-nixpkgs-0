From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymedio: drop
Date: Mon, 03 Aug 2026 09:48:16 +0000
Message-ID: <547338.rc3702889952@nixpkgs.nixlore.dev>
In-Reply-To: <547338.patch.19f63a1dfca6@nixpkgs.nixlore.dev>
References: <547338@nixpkgs.nixlore.dev> <547338.patch.19f63a1dfca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547338#discussion_r3702889952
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

Please add an entry in `pkgs/top-level/python-aliases.nix` explaining why the package was removed.
