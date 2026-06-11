From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Thu, 11 Jun 2026 10:54:29 +0000
Message-ID: <529449.rc3395273301@nixpkgs.nixlore.dev>
In-Reply-To: <529449.rc3394697002@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev> <529449.rc3394697002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#discussion_r3395273301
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

> > you can't because the entire object was overwritten.
> 
> What do you mean by "you can't"? What exactly happens?

@Seudonym could you please answer this question?
