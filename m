From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] nixos/profiles/minimal/bootable: init
Date: Wed, 08 Apr 2026 07:34:11 +0000
Message-ID: <507740.rc3049823695@nixpkgs.nixlore.dev>
In-Reply-To: <507740.patch.7cfc7390e911@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev> <507740.patch.7cfc7390e911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740#discussion_r3049823695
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

For cases like this where a "core" module configures a service, wouldn't it be better to move the configuration to the service module, if possible?
