From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11.persistenced: fix build
Date: Tue, 02 Sep 2025 15:35:15 +0000
Message-ID: <439514.rc2316461129@nixpkgs.nixlore.dev>
In-Reply-To: <439514.rc2316350789@nixpkgs.nixlore.dev>
References: <439514@nixpkgs.nixlore.dev> <439514.rc2316350789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439514#discussion_r2316461129
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
> @@ -39,10 +54,10 @@ stdenv.mkDerivation {
> [...]
>    NIX_LDFLAGS = [ "-ltirpc" ];
>  
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://www.nvidia.com/object/unix.html";
>      description = "Settings application for NVIDIA graphics cards";
> -    license = licenses.unfreeRedistributable;
> +    license = lib.licenses.mit;

https://github.com/NVIDIA/nvidia-persistenced/blob/main/COPYING
