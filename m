From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Thu, 11 Jun 2026 09:16:21 +0000
Message-ID: <529449.rc3394697002@nixpkgs.nixlore.dev>
In-Reply-To: <529449.patch.c13c604a7a04@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev> <529449.patch.c13c604a7a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#discussion_r3394697002
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -309,14 +309,39 @@ let
>            "folders"
>            "devices"
>            "guiPasswordFile"
> +          "defaults"
>          ])
>          (map (subOption: ''
> -          curl -X PUT -d ${
> +          curl -X PATCH -d ${

Why exactly is this needed (I admit I didn't read thoroughly the issue your PR is fixing).
