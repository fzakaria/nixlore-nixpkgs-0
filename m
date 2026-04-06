From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin (149.0): constantly crashing
Date: Mon, 06 Apr 2026 11:35:24 +0000
Message-ID: <507167.c4192024878@nixpkgs.nixlore.dev>
In-Reply-To: <507167@nixpkgs.nixlore.dev>
References: <507167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507167#issuecomment-4192024878
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error `failed to import supplied dmabufs: One or more argument values are invalid` may be related to NVIDIA driver:

https://forums.developer.nvidia.com/t/wayland-on-egpu-nvidia-driver-failing-to-provide-buffers/276260
https://github.com/gfx-rs/wgpu/issues/3747
https://github.com/NVIDIA/egl-wayland/issues/41
https://github.com/NVIDIA/egl-wayland/issues/72

I cannot reproduce the problem with my Radeon desktop.

@hedning do you have any insights on this? Firefox crashes when playing a video on fullscreen.
