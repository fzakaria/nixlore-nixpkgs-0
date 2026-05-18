From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.melondsds: init at 1.2.0
Date: Mon, 18 May 2026 13:51:00 +0000
Message-ID: <475067.rc3259419149@nixpkgs.nixlore.dev>
In-Reply-To: <475067.patch.3537e7ad7f42@nixpkgs.nixlore.dev>
References: <475067@nixpkgs.nixlore.dev> <475067.patch.3537e7ad7f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475067#discussion_r3259419149
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/melondsds.nix b/pkgs/applications/emulators/libretro/cores/melondsds.nix
> @@ -0,0 +1,109 @@
> [...]
> +    repo = "pntr";
> +    rev = "650237a524ea4fc953de7223a1587c83f2696794";
> +    hash = "sha256-qGWPlHkcW/wavxRN76SHiEKCl2b1VZR+O9YrZOFZL0I=";
> +  };
> +  yamc-src = fetchFromGitHub {
> +    owner = "yohhoy";
> +    repo = "yamc";
> +    rev = "4e015a7e8eb0d61c34e6928676c8c78881a72d73";

https://github.com/JesseTG/melonds-ds/blob/33c48260402865ef77667487528efd5ca7ce1233/cmake/FetchDependencies.cmake#L51 ✅.
