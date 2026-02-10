From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_535: drop
Date: Tue, 10 Feb 2026 12:05:00 +0000
Message-ID: <489047.rc2787569480@nixpkgs.nixlore.dev>
In-Reply-To: <489047.patch.62ee4aa343af@nixpkgs.nixlore.dev>
References: <489047@nixpkgs.nixlore.dev> <489047.patch.62ee4aa343af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489047#discussion_r2787569480
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -150,21 +150,6 @@ rec {
>      useFabricmanager = true;
>    };
>  
> -  # Update note:
> -  # If you add a legacy driver here, also update `top-level/linux-kernels.nix`,
> -  # adding to the `nvidia_x11_legacy*` entries.

This note should not be removed
