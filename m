From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhd: init at 2.6.0-unstable
Date: Wed, 08 Oct 2025 07:22:44 +0000
Message-ID: <449643.rc2412848341@nixpkgs.nixlore.dev>
In-Reply-To: <449643.rc2412504227@nixpkgs.nixlore.dev>
References: <449643@nixpkgs.nixlore.dev> <449643.rc2412504227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449643#discussion_r2412848341
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3739,6 +3739,8 @@ with pkgs;
>  
>    openhantek6022 = libsForQt5.callPackage ../applications/science/electronics/openhantek6022 { };
>  
> +  openhd_sdl2 = callPackage ../by-name/op/openhd/package.nix { withSDL2 = true; };
> +

ok seems like having both cached is also not that interesting
