From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: fix descriptions
Date: Sun, 07 Sep 2025 02:50:24 +0000
Message-ID: <440802.rc2328450884@nixpkgs.nixlore.dev>
In-Reply-To: <440802.rc2328448093@nixpkgs.nixlore.dev>
References: <440802@nixpkgs.nixlore.dev> <440802.rc2328448093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440802#discussion_r2328450884
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -47,9 +47,9 @@ in
>  
>    options = {
>      services.desktopManager.cosmic = {
> -      enable = lib.mkEnableOption "Enable the COSMIC desktop environment";
> +      enable = lib.mkEnableOption "COSMIC desktop environment";
>  
> -      showExcludedPkgsWarning = lib.mkEnableOption "Disable the warning for excluding core packages." // {
> +      showExcludedPkgsWarning = lib.mkEnableOption "the warning for excluding core packages." // {

Not exactly, but mkEnableOption already adds it, so I removed it
