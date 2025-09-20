From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Sat, 20 Sep 2025 13:49:30 +0000
Message-ID: <444603.rc2365636882@nixpkgs.nixlore.dev>
In-Reply-To: <444603.patch.df7054275532@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.patch.df7054275532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2365636882
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13099,6 +13089,8 @@ with pkgs;
>  
>    twinkle = qt5.callPackage ../applications/networking/instant-messengers/twinkle { };
>  
> +  linphonePackages = callPackage ../applications/networking/instant-messengers/linphone { };

I think you need `recurseIntoAttrs` here so that Hydra descends into this attrset.
