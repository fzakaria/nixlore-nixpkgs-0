From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Thu, 07 Aug 2025 15:50:17 +0000
Message-ID: <430636.rc2260746947@nixpkgs.nixlore.dev>
In-Reply-To: <430636.rc2260718945@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev> <430636.rc2260718945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#discussion_r2260746947
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/partition-manager.nix b/nixos/modules/programs/partition-manager.nix
> @@ -15,7 +15,7 @@ in
>      programs.partition-manager = {
>        enable = lib.mkEnableOption "KDE Partition Manager";
>  
> -      package = lib.mkPackageOption pkgs [ "libsForQt5" "partitionmanager" ] { };
> +      package = lib.mkPackageOption pkgs [ "kdePackages" "partitionmanager" ] { };

No, the release note will be "we deleted all of Plasma 5".
