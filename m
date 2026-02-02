From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Mon, 02 Feb 2026 10:55:52 +0000
Message-ID: <484382.rc2753749518@nixpkgs.nixlore.dev>
In-Reply-To: <484382.rc2746158694@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev> <484382.rc2746158694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#discussion_r2753749518
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -123,7 +123,24 @@ let
>          AmbientCapabilities = [
>            "CAP_NET_ADMIN"
>            "CAP_NET_RAW"
> +        ] ++ lib.optional (!cfg.enableHardening) [

Fixed.
