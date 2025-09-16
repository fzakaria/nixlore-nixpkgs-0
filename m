From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia open module automatically opts into kernel parameter nvidia.NVreg_OpenRmEnableUnsupportedGpus=1
Date: Tue, 16 Sep 2025 16:55:17 +0000
Message-ID: <438930.c3299600018@nixpkgs.nixlore.dev>
In-Reply-To: <438930@nixpkgs.nixlore.dev>
References: <438930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438930#issuecomment-3299600018
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From Nvidia's [docs](https://download.nvidia.com/XFree86/Linux-x86_64/515.43.04/README/kernel_open.html#:~:text=Use%20of%20the,parameter%20to%201):

> Use of the open kernel modules on GeForce and Workstation GPUs should be considered alpha-quality in this release due to the missing features listed above. To enable use of the open kernel modules on GeForce and Workstation GPUs, set the "NVreg_OpenRmEnableUnsupportedGpus" nvidia.ko kernel module parameter to 1.

> The need for this kernel module parameter will be removed in a future release once performance and functionality in the open kernel modules matures and meets or exceeds that of the proprietary kernel modules.
