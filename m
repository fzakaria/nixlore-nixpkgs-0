From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svp: 4.6.263 -> 4.7.305
Date: Sat, 25 Oct 2025 06:12:13 +0000
Message-ID: <455327.rc2462600939@nixpkgs.nixlore.dev>
In-Reply-To: <455327.patch.62f5b273a0b7@nixpkgs.nixlore.dev>
References: <455327@nixpkgs.nixlore.dev> <455327.patch.62f5b273a0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455327#discussion_r2462600939
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svp/package.nix b/pkgs/by-name/sv/svp/package.nix
> @@ -40,48 +34,39 @@ let
> [...]
> -    zenity
> -    libmediainfo
> -    libsForQt5.qtbase
> -    libsForQt5.qtwayland
> -    libsForQt5.qtdeclarative
> -    libsForQt5.qtscript
> -    libsForQt5.qtsvg
> -    libusb1

I suggest keeping ffmpeg, libmediainfo and libusb1 in place. IIRC these are used by the transcoding and lighting features in SVP.
