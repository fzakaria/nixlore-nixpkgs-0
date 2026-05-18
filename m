From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.dc_580: 580.159.03 -> 580.159.04
Date: Mon, 18 May 2026 20:03:28 +0000
Message-ID: <520219.rc3261751190@nixpkgs.nixlore.dev>
In-Reply-To: <520219.rc3247350274@nixpkgs.nixlore.dev>
References: <520219@nixpkgs.nixlore.dev> <520219.rc3247350274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520219#discussion_r3261751190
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

No sign that nvidia is pushing the persistenced to their public repos, so I'll consider this good enough.
