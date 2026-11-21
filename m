From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Sat, 21 Nov 2026 15:13:48 +0000
Message-ID: <589625.rc4653331697@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4646931231@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4646931231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4653331697
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -22,11 +23,6 @@ let
>      destination = "/etc/udev/hwdb.d/99-local.hwdb";
>    };

It seems pretty much exactly the same to me just with another destination in /etc. But fine by me if you prefer doing that separately.
