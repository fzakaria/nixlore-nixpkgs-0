From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Mon, 02 Feb 2026 10:54:51 +0000
Message-ID: <484382.rc2753745704@nixpkgs.nixlore.dev>
In-Reply-To: <484382.rc2752672033@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev> <484382.rc2752672033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#discussion_r2753745704
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -598,6 +603,22 @@ in
>          '';
>        };
>  
> +      enableHardening = mkOption {
> +        default = false;

Actually this was a left-over from testing. It's supposed to be on by default.
