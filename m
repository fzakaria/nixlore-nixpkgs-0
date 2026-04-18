From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sat, 18 Apr 2026 02:56:51 +0000
Message-ID: <510962.c4272496185@nixpkgs.nixlore.dev>
In-Reply-To: <510962@nixpkgs.nixlore.dev>
References: <510962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510962#issuecomment-4272496185
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module handles the open driver automatically with `hardware.nvidia.open`.
Better to use `config.boot.kernelPackages.nvidiaPackages.stable`

I also can't reproduce the issue using the latest NVIDIA driver + latest kernel.
