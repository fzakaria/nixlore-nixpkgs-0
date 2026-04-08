From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] nixos/profiles/minimal/bootable: init
Date: Wed, 08 Apr 2026 09:15:30 +0000
Message-ID: <507740.rc3050346990@nixpkgs.nixlore.dev>
In-Reply-To: <507740.rc3049823695@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev> <507740.rc3049823695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740#discussion_r3050346990
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
> @@ -81,8 +82,6 @@ in
>  
>      environment.sessionVariables.TZDIR = "/etc/zoneinfo";
>  
> -    services.geoclue2.enable = lib.mkIf (lcfg.provider == "geoclue2") true;

> Well, yes, but it's really a kludge.

I am sorry, but this sounds more like a personal preference of you and less than a practical argument? If you want to convince me to change, I'd prefer if you could engage with my argument.

> Ok.

I am sure it's not intentional, but acknowledging a comment like that and then proceeding to ignore it can come of as a bit impolite :)
