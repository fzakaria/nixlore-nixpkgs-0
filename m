From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yggdrasil: refactor
Date: Mon, 22 Sep 2025 06:55:46 +0000
Message-ID: <444604.rc2366899178@nixpkgs.nixlore.dev>
In-Reply-To: <444604.patch.2245c43b61a8@nixpkgs.nixlore.dev>
References: <444604@nixpkgs.nixlore.dev> <444604.patch.2245c43b61a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444604#discussion_r2366899178
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -124,12 +183,6 @@ in
>  
>        package = lib.mkPackageOption pkgs "yggdrasil" { };
>  
> -      persistentKeys = lib.mkEnableOption ''

Please add a release note entry summarizing the changes.
