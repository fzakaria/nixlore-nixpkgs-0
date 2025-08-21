From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libtatsu: init at 1.0.5; idevicerestore: 1.0.0+date=2023-05-23 -> 1.0.0-unstable-2025-08-21
Date: Thu, 21 Aug 2025 13:33:51 +0000
Message-ID: <435575.rc2291083562@nixpkgs.nixlore.dev>
In-Reply-To: <435575.patch.f026e98decc7@nixpkgs.nixlore.dev>
References: <435575@nixpkgs.nixlore.dev> <435575.patch.f026e98decc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435575#discussion_r2291083562
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idevicerestore/package.nix b/pkgs/by-name/id/idevicerestore/package.nix
> @@ -1,25 +1,26 @@
> [...]
> +, libusbmuxd
> +, libtatsu
> +,
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "idevicerestore";
> -  version = "1.0.0+date=2023-05-23";

idk, shouldn't this be something like 1.0.0-unstable-2025-08-21?
