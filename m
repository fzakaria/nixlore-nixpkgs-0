From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 08:17:17 +0000
Message-ID: <451098.rc2423400269@nixpkgs.nixlore.dev>
In-Reply-To: <451098.patch.392900bf7624@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.patch.392900bf7624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2423400269
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pingus/package.nix b/pkgs/by-name/pi/pingus/package.nix
> @@ -1,55 +1,87 @@
> [...]
> +    sha256 = "sha256-S0JBAYHCFnEmfweJ7pFr+nbgLHVQDECP4DuJ5YunoOA=";
> +  };
>  
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> -    git
> +

Do we need these empty lines, here and also some below?  I suggest to drop them, but that can be considered non-blocking.
