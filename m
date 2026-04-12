From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sun, 12 Apr 2026 15:58:07 +0000
Message-ID: <498612.r4095229033@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#pullrequestreview-4095229033
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm now running this PR on my local Nvidia desktop, without issues so far. Testing involved open kernel modules, proprietary modules, Kwin6 (Wayland session), Xwayland, Vulkan, OpenGL and CUDA.

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
