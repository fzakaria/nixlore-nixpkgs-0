From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.melondsds: init at 1.2.0
Date: Mon, 18 May 2026 13:48:49 +0000
Message-ID: <475067.rc3259404130@nixpkgs.nixlore.dev>
In-Reply-To: <475067.patch.3537e7ad7f42@nixpkgs.nixlore.dev>
References: <475067@nixpkgs.nixlore.dev> <475067.patch.3537e7ad7f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475067#discussion_r3259404130
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/melondsds.nix b/pkgs/applications/emulators/libretro/cores/melondsds.nix
> @@ -0,0 +1,109 @@
> [...]
> +  mkLibretroCore,
> +}:
> +let
> +  # https://github.com/JesseTG/melonds-ds/blob/33c48260402865ef77667487528efd5ca7ce1233/cmake/FetchDependencies.cmake#L44
> +  melonDS-src = fetchFromGitHub {
> +    owner = "JesseTG";
> +    repo = "melonDS";
> +    rev = "f6692dff8c0c53f77639a08e5e746a286312bb41";

https://github.com/JesseTG/melonds-ds/blob/33c48260402865ef77667487528efd5ca7ce1233/cmake/FetchDependencies.cmake#L44 ✅.
