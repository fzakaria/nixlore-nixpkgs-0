From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 14:05:32 +0000
Message-ID: <487045.rc2777591088@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2766015791@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2766015791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2777591088
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -38,6 +38,10 @@ in
>    options.programs.steam = {
>      enable = lib.mkEnableOption "steam";
>  
> +    millennium = {
> +      enable = lib.mkEnableOption "Enable Millennium, a steam plugin and theme framework";

implemented
