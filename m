From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.melondsds: init at 1.2.0
Date: Mon, 18 May 2026 13:50:11 +0000
Message-ID: <475067.rc3259413802@nixpkgs.nixlore.dev>
In-Reply-To: <475067.patch.3537e7ad7f42@nixpkgs.nixlore.dev>
References: <475067@nixpkgs.nixlore.dev> <475067.patch.3537e7ad7f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475067#discussion_r3259413802
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/melondsds.nix b/pkgs/applications/emulators/libretro/cores/melondsds.nix
> @@ -0,0 +1,109 @@
> [...]
> +    repo = "libretro-common";
> +    rev = "8e2b884db16711a999a0e46a02a3dc0be294b048";
> +    hash = "sha256-NYxi1BADUgMAtLfmYcOIhTAnmJ/LYd0OyfPKx6lorw4=";
> +  };
> +  embed-binaries-src = fetchFromGitHub {
> +    owner = "andoalon";
> +    repo = "embed-binaries";
> +    rev = "21f28cabbba02cd657578c70b7aedd0f141467ff";

https://github.com/JesseTG/melonds-ds/blob/33c48260402865ef77667487528efd5ca7ce1233/cmake/FetchDependencies.cmake#L46 ✅.
