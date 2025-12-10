From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_6_18.nvidia_x11: Fails to build due to get_dev_pagemap API change
Date: Wed, 10 Dec 2025 22:17:01 +0000
Message-ID: <467814.c3639187056@nixpkgs.nixlore.dev>
In-Reply-To: <467814@nixpkgs.nixlore.dev>
References: <467814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467814#issuecomment-3639187056
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _~[@limwa](https://github.com/limwa) it's merged in master but not backported to nixos-unstable yet: https://github.com/Kiskae/nixpkgs/blob/2d293cbfa5a793b4c50d17c05ef9e385b90edf6c/pkgs/os-specific/linux/nvidia-x11/default.nix#L112-L119~_
> 
> whoops! my bad it is, it showed me @Kiskae/nixpkgs instead of @NixOS/nixpkgs :
> 
> [nixpkgs/pkgs/os-specific/linux/nvidia-x11/default.nix](https://github.com/NixOS/nixpkgs/blob/f61125a668a320878494449750330ca58b78c557/pkgs/os-specific/linux/nvidia-x11/default.nix#L112-L119)
> 
> Lines 112 to 119 in [f61125a](/NixOS/nixpkgs/commit/f61125a668a320878494449750330ca58b78c557)
> 
>  beta = selectHighestVersion latest (generic { 
>    version = "590.44.01"; 
>    sha256_64bit = "sha256-VbkVaKwElaazojfxkHnz/nN/5olk13ezkw/EQjhKPms="; 
>    sha256_aarch64 = "sha256-gpqz07aFx+lBBOGPMCkbl5X8KBMPwDqsS+knPHpL/5g="; 
>    openSha256 = "sha256-ft8FEnBotC9Bl+o4vQA1rWFuRe7gviD/j1B8t0MRL/o="; 
>    settingsSha256 = "sha256-wVf1hku1l5OACiBeIePUMeZTWDQ4ueNvIk6BsW/RmF4="; 
>    persistencedSha256 = "sha256-nHzD32EN77PG75hH9W8ArjKNY/7KY6kPKSAhxAWcuS4="; 
>  });

This setting works in nixOS 25.11
