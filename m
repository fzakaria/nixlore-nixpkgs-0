From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sat, 08 Aug 2026 22:01:34 +0000
Message-ID: <550592.rc3741761960@nixpkgs.nixlore.dev>
In-Reply-To: <550592.rc3741753461@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.rc3741753461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3741761960
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/knotifyconfig/default.nix b/pkgs/kde/frameworks/knotifyconfig/default.nix
> @@ -1,9 +1,12 @@
> [...]
>    mkKdeDerivation,
>    libcanberra,
> +  lib,
>  }:
>  mkKdeDerivation {
>    pname = "knotifyconfig";
>  
>    extraBuildInputs = [ libcanberra ];

For knotifications libcanberra was simply not used on darwin https://github.com/KDE/knotifications/blob/36f949bb3a6dfc0864d5c65aeb08fae4e629c1d1/CMakeLists.txt#L80

Meanwhile knotifyconfig: https://github.com/KDE/knotifyconfig/blob/968884be5544db71b234c87add021ff344bfde21/CMakeLists.txt#L51
