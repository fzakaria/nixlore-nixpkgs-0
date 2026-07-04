From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.versatile_thermostat: 9.3.3 -> 10.0.2
Date: Sat, 04 Jul 2026 22:32:43 +0000
Message-ID: <538043.rc3523944712@nixpkgs.nixlore.dev>
In-Reply-To: <538043.r4630343864@nixpkgs.nixlore.dev>
References: <538043@nixpkgs.nixlore.dev> <538043.r4630343864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538043#discussion_r3523944712
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -236,6 +236,7 @@ let
>  
>        # internal python packages only consumed by home-assistant itself
>        hass-web-proxy-lib = self.callPackage ./python-modules/hass-web-proxy-lib { };
> +      vtherm-api = self.callPackage ./python-modules/vtherm-api { };

pkgs/top-level/python-packages.nix is the correct place to add this
