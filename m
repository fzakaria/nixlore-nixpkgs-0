From: "HeroBrine1st" <HeroBrine1st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: bind /etc/egl to fix EGL on NVIDIA systems
Date: Sat, 24 Oct 2026 12:04:04 +0000
Message-ID: <578041.c6383976785@nixpkgs.nixlore.dev>
In-Reply-To: <578041@nixpkgs.nixlore.dev>
References: <578041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578041#issuecomment-6383976785
X-GitHub-Login: HeroBrine1st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uhh, that seems wrong? We should not have anything in /etc/egl, and whatever is setting that up needs to move to /run/opengl-driver. Or are we talking about non-NixOS systems here?

Well.. it's quite the contrary

https://github.com/NixOS/nixpkgs/blob/208233e50555a56ae392ba82b1e08bfde074340e/nixos/modules/hardware/video/nvidia.nix#L694-L701

It's required in /etc/egl for some applications, another example is gamescope
