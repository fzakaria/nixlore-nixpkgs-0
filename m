From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Thu, 21 Aug 2025 09:40:01 +0000
Message-ID: <429624.c3209770171@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3209770171
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using `boot.kernelPackages = pkgs.linuxPackages_zen;`. Any ideas on how can I pin to the Zen 6.15 kernel, to avoid issues until NixOS 25.11 is released? I can see how to pin the normal 6.15 kernel, but not the Zen one.
