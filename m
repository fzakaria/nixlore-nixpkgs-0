From: "laczek14" <laczek14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Mon, 07 Sep 2026 22:22:22 +0000
Message-ID: <554125.c5576178286@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5576178286
X-GitHub-Login: laczek14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was just updating my system and got a similar error when forcing the use of the `kernel 7.2`, but with the option `hardware.nvidia.open = false;`. just wanted to put my two cents, I reverted the kernel version to `7.1` temporarily.

If you're using the newest drivers I recommend using nvidia-open 
https://wiki.archlinux.org/title/NVIDIA
