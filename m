From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: nvidia application profile
Date: Sun, 07 Dec 2025 08:38:48 +0000
Message-ID: <468569.r3549165919@nixpkgs.nixlore.dev>
In-Reply-To: <468569@nixpkgs.nixlore.dev>
References: <468569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468569#pullrequestreview-3549165919
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to affect all(?) Wayland compositors, depending on usage pattern: https://github.com/NVIDIA/egl-wayland/issues/126#issuecomment-2379945259

Would it make sense to add this workaround globally to `nixos/modules/hardware/video/nvidia.nix` instead?

cc nvidia_x11 maintainers @Kiskae @edwtjo
