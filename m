From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openterface-qt: 0.5.28 -> 0.5.31, change udev rules
Date: Sun, 23 Aug 2026 21:12:45 +0000
Message-ID: <555857.rc3839611475@nixpkgs.nixlore.dev>
In-Reply-To: <555857.patch.7f5d9ff5fde3@nixpkgs.nixlore.dev>
References: <555857@nixpkgs.nixlore.dev> <555857.patch.7f5d9ff5fde3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555857#discussion_r3839611475
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openterface-qt/package.nix b/pkgs/by-name/op/openterface-qt/package.nix
> @@ -15,15 +15,19 @@
>    ffmpeg,
>  }:
>  let
> -  # Based on upstream instructions: https://github.com/TechxArtisanStudio/Openterface_QT#for-linux-users
> -  udevRules = writeText "60-openterface.rules" ''
> +  # Based on upstream instructions: https://github.com/TechxArtisanStudio/Openterface_QT#option-3-manual-installation
> +  # some information got from:
> +  # https://github.com/TechxArtisanStudio/Openterface_QT/blob/main/packaging/archlinux/openterfaceqt-udev.rules

Is need to use some rules from here?
