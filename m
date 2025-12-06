From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: change imageFile option type
Date: Sat, 06 Dec 2025 07:28:51 +0000
Message-ID: <467928.rc2594624811@nixpkgs.nixlore.dev>
In-Reply-To: <467928.rc2592576279@nixpkgs.nixlore.dev>
References: <467928@nixpkgs.nixlore.dev> <467928.rc2592576279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467928#discussion_r2594624811
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -30,7 +30,7 @@ let
>          };
>  
>          imageFile = mkOption {
> -          type = with types; nullOr package;
> +          type = with types; nullOr pathInStore;

Oops yes I did. Thanks for checking me.
