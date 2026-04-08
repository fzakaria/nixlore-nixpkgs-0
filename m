From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] nixos/profiles/minimal/bootable: init
Date: Wed, 08 Apr 2026 09:04:09 +0000
Message-ID: <507740.rc3050286030@nixpkgs.nixlore.dev>
In-Reply-To: <507740.rc3049823695@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev> <507740.rc3049823695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740#discussion_r3050286030
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
> @@ -81,8 +82,6 @@ in
>  
>      environment.sessionVariables.TZDIR = "/etc/zoneinfo";
>  
> -    services.geoclue2.enable = lib.mkIf (lcfg.provider == "geoclue2") true;

> So https://github.com/NixOS/nixpkgs/pull/507695 would be the best place IMO.

Ok.

> So the approach here is to keep mass-changes as mechanical and boring

Well, yes, but it's really a kludge.
