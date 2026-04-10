From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 1.23.1 -> 1.26.2
Date: Fri, 10 Apr 2026 12:28:01 +0000
Message-ID: <508533.rc3064224030@nixpkgs.nixlore.dev>
In-Reply-To: <508533.patch.9aa541565706@nixpkgs.nixlore.dev>
References: <508533@nixpkgs.nixlore.dev> <508533.patch.9aa541565706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508533#discussion_r3064224030
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -59,22 +59,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    hash = "sha256-nBjAmXzjR0qGCM91UAonQKP0NG7+DXImueSbhbnMK/k=";
> +    hash = "sha256-tCp5qLZVo93H8VIToU3mkmwNsVXOAd1IEsL6RlazPXo=";
>    };
>  
>    patches = [
>      # podman should be installed with nix; disable auto-installation
>      ./extension-no-download-podman.patch
> +    ./system-defaults-dir.patch

This is behavioral change that is not backportable. Overall, please avoid including unrelated changes in backports.
