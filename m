From: "SirenGlitch" <SirenGlitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Wed, 27 Aug 2025 13:16:48 +0000
Message-ID: <429624.c3228174052@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3228174052
X-GitHub-Login: SirenGlitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, new to Nix and NixOS here so please bear with me a bit

Currently using `boot.kernelPackages = pkgs.linuxPackages_latest` (6.16.3) and as of right now I just have this as my NVIDIA config (copied from the [NixOS NVIDIA wiki page](https://wiki.nixos.org/wiki/NVIDIA#Kernel_modules_from_NVIDIA))
```nix
{
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;  # see the note above
}
```

What changes do I need to make to be able to get the NVIDIA drivers installed and avoid the build failure?

Edit: Typo
