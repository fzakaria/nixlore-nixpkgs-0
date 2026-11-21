From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Sat, 21 Nov 2026 12:57:59 +0000
Message-ID: <589625.rc4652578411@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4629247887@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4629247887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4652578411
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -266,6 +262,27 @@ in
>          '';
>        };
>  
> +      rules = lib.mkOption {
> +        default = {

How's this?
