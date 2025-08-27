From: "SirenGlitch" <SirenGlitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Wed, 27 Aug 2025 16:53:01 +0000
Message-ID: <429624.c3228988706@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3228988706
X-GitHub-Login: SirenGlitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to use the LTS kernel 6.12, so remove `boot.kernelPackages = pkgs.linuxPackages_latest`.

Exactly what I was looking for, thank you!
