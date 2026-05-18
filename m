From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.melondsds: init at 1.2.0
Date: Mon, 18 May 2026 13:52:23 +0000
Message-ID: <475067.rc3259428621@nixpkgs.nixlore.dev>
In-Reply-To: <475067.patch.3537e7ad7f42@nixpkgs.nixlore.dev>
References: <475067@nixpkgs.nixlore.dev> <475067.patch.3537e7ad7f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475067#discussion_r3259428621
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/melondsds.nix b/pkgs/applications/emulators/libretro/cores/melondsds.nix
> @@ -0,0 +1,109 @@
> [...]
> +    rev = "4e015a7e8eb0d61c34e6928676c8c78881a72d73";
> +    hash = "sha256-J5wAqF5yQ5KYArJJyKzaqscWsXq+KAPKXybYfVgasXs=";
> +  };
> +  # using nixpkgs zlib gives a linking error
> +  zlib-src = fetchFromGitHub {
> +    owner = "madler";
> +    repo = "zlib";
> +    rev = "570720b0c24f9686c33f35a1b3165c1f568b96be";

https://github.com/JesseTG/melonds-ds/blob/33c48260402865ef77667487528efd5ca7ce1233/cmake/FetchDependencies.cmake#L57
https://github.com/madler/zlib/releases/tag/v1.3.1.2 ✅.
