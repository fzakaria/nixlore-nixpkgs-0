From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: move some things to 64-bit only
Date: Thu, 12 Nov 2026 17:32:11 +0000
Message-ID: <587097.rc4553992971@nixpkgs.nixlore.dev>
In-Reply-To: <587097.patch.6a71de402e9c@nixpkgs.nixlore.dev>
References: <587097@nixpkgs.nixlore.dev> <587097.patch.6a71de402e9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587097#discussion_r4553992971
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
> @@ -79,11 +82,6 @@ let
>              libudev0-shim
>              libva
>              vulkan-loader
> -
> -            networkmanager
> -            # not documented, used for network status things in Big Picture
> -            # FIXME: figure out how to only build libnm?

Instead of deleting, FIXME should be moved inside networkmanager expression
