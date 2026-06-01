From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add missing qtimageformats dependency
Date: Mon, 01 Jun 2026 14:27:25 +0000
Message-ID: <526323.rc3334884743@nixpkgs.nixlore.dev>
In-Reply-To: <526323.rc3334844464@nixpkgs.nixlore.dev>
References: <526323@nixpkgs.nixlore.dev> <526323.rc3334844464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526323#discussion_r3334884743
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
> @@ -56,5 +59,11 @@ mkKdeDerivation {
>      "--set FREI0R_PATH ${frei0r}/lib/frei0r-1"
>    ];
>  
> -  meta.mainProgram = "kdenlive";
> +  meta = {
> +    teams = with lib.teams; [

https://nlnet.nl/project/Kdenlive

Kdenlive is covered by NGI0 Commons grant and it makes sense to add ngi team, but I think we can live without it.
