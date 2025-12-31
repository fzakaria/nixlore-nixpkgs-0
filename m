From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Wed, 31 Dec 2025 05:19:40 +0000
Message-ID: <472353.rc2654821408@nixpkgs.nixlore.dev>
In-Reply-To: <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2654821408
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/bore.nix b/nixos/modules/services/networking/bore/bore.nix
> @@ -118,7 +119,7 @@ in
>            findDuplicates =
>              list:
>              lib.mapAttrsToList (_: x: builtins.elemAt x 0) (
> -              lib.filterAttrs (_: x: (builtins.length x) > 1) (builtins.groupBy (toString) list)
> +              lib.filterAttrs (_: x: (builtins.length x) > 1) (builtins.groupBy toString list)

Same
