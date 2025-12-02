From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.beta: 580.65.06 -> 590.44.01
Date: Tue, 02 Dec 2025 21:51:59 +0000
Message-ID: <467274.c3604118615@nixpkgs.nixlore.dev>
In-Reply-To: <467274@nixpkgs.nixlore.dev>
References: <467274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467274#issuecomment-3604118615
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given how much  https://github.com/NVIDIA
[open-gpu-kernel-modules](https://github.com/NVIDIA/open-gpu-kernel-modules) seems to lag behind (around a day each time) with the kernel module, I'm starting to wonder if we should start pulling it from Nvidia servers directly.

I.e. from https://download.nvidia.com/XFree86/NVIDIA-kernel-module-source/

I believe some distros do this.
Because the open driver does go live with main driver, but it doesn't show on GitHub for a good while each time I've looked, unfortunately.
