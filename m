From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Fri, 27 Nov 2026 22:33:49 +0000
Message-ID: <589625.rc4724133680@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4646937752@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4646937752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4724133680
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -22,11 +23,6 @@ let
> [...]
>    };
>  
> -  nixosRules = ''
> -    # Needed for gpm.
> -    SUBSYSTEM=="input", KERNEL=="mice", TAG+="systemd"
> -  '';
> -
>    nixosInitrdRules = ''

You can look at https://github.com/NixOS/nixpkgs/blob/master/nixos%2Ftests%2Fsystemd-initrd-simple.nix for example for how to test initrd stuff in a VM test.
