From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_6_18.nvidia_x11: Fails to build due to get_dev_pagemap API change
Date: Sat, 06 Dec 2025 17:45:10 +0000
Message-ID: <467814.c3620802561@nixpkgs.nixlore.dev>
In-Reply-To: <467814@nixpkgs.nixlore.dev>
References: <467814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467814#issuecomment-3620802561
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this is fixed in the beta drivers in `nixos-unstable` (thanks to https://github.com/NixOS/nixpkgs/pull/467274). If you're okay with using the beta drivers, you can use `hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;` in your configuration.
