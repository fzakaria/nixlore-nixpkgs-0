From: "aSapien" <aSapien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: use setup.sh script in setup_cmd
Date: Mon, 22 Jun 2026 10:12:53 +0000
Message-ID: <533752.rc3451397700@nixpkgs.nixlore.dev>
In-Reply-To: <533752.rc3447706706@nixpkgs.nixlore.dev>
References: <533752@nixpkgs.nixlore.dev> <533752.rc3447706706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533752#discussion_r3451397700
X-GitHub-Login: aSapien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -46,7 +46,7 @@ let
>      xsessions = "${dmcfg.sessionData.desktops}/share/xsessions";
>      xauth_cmd = lib.optionalString xcfg.enable "${pkgs.xauth}/bin/xauth";
>      x_cmd = lib.optionalString xcfg.enable xserverWrapper;
> -    setup_cmd = dmcfg.sessionData.wrapper;

I'm a bit confused. If this value exists, why would the config try to load `/etc/ly/setup.sh` to begin with?
