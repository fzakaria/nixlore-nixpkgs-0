From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 13 Mar 2026 19:41:26 +0000
Message-ID: <498612.c4057541672@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4057541672
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos works around this by aliasing `/etc/egl/egl_external_platform.d"`: https://github.com/ccicnce113424/nixpkgs/blob/8c4e6f3cc3acf521790b5c85c77b8447132235be/nixos/modules/hardware/video/nvidia.nix#L619

but I agree that its not amazing
