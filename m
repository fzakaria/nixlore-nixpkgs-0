From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Tue, 04 Aug 2026 20:57:09 +0000
Message-ID: <548689.rc3716126669@nixpkgs.nixlore.dev>
In-Reply-To: <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3716126669
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -271,19 +382,9 @@ in
> [...]
> -      enable3G = lib.mkIf cfg.enableStatic false;
> -      enableCDMA = lib.mkIf cfg.enableStatic false;
> -      enableModemGPS = lib.mkIf cfg.enableStatic false;
> -      enableNmea = lib.mkIf cfg.enableStatic false;
> -      enableWifi = lib.mkIf cfg.enableStatic false;
> -      staticLatitude = lib.mkDefault config.location.latitude;
> -      staticLongitude = lib.mkDefault config.location.longitude;
> -    };

Let's re-add this, move it to respective option defaults, so it is documented too
