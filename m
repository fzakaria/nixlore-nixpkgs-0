From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.dc_580: 580.159.03 -> 580.159.04
Date: Fri, 15 May 2026 09:52:02 +0000
Message-ID: <520219.rc3247350274@nixpkgs.nixlore.dev>
In-Reply-To: <520219.patch.623d0b102e31@nixpkgs.nixlore.dev>
References: <520219@nixpkgs.nixlore.dev> <520219.patch.623d0b102e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520219#discussion_r3247350274
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -127,12 +127,13 @@ rec {
> [...]
>  
>    dc_580 = generic rec {
> -    version = "580.159.03";
> +    version = "580.159.04";
>      url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
> -    sha256_64bit = "sha256-MshdmbD2QMlQH2GzndrSCP0CiNAVxPvF/QQ1wHeD+nc=";
> +    sha256_64bit = "sha256-weZnYbCI0Xs632y2l53przi+JoTRArABoXbc+vq9yh4=";
> +    persistencedVersion = "580.159.03";

https://github.com/NixOS/nixpkgs/pull/520219#issuecomment-4458521671
