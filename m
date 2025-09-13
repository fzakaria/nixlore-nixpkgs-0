From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: allow duplicate network blocks
Date: Sat, 13 Sep 2025 15:35:14 +0000
Message-ID: <441410.rc2346795996@nixpkgs.nixlore.dev>
In-Reply-To: <441410.patch.18a21482c450@nixpkgs.nixlore.dev>
References: <441410@nixpkgs.nixlore.dev> <441410.patch.18a21482c450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441410#discussion_r2346795996
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
> @@ -72,8 +106,10 @@ let
>              fallbackToWPA2 = lib.mkDefault true;
>  
>              # secrets
> +            # FIXME: it seems like using "psk_nixos_test2" would not work

It should be fixed now.
