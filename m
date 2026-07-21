From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-kernel: invalid variable name: `KERNEL_KCFLAGS+'
Date: Tue, 21 Jul 2026 17:26:04 +0000
Message-ID: <473637.c5037026404@nixpkgs.nixlore.dev>
In-Reply-To: <473637@nixpkgs.nixlore.dev>
References: <473637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473637#issuecomment-5037026404
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some traceback:
https://github.com/NixOS/nixpkgs/blob/6fca7073db4b529fb1db75cb03e8dc8c76b1a260/pkgs/os-specific/linux/zfs/generic.nix#L221
https://github.com/NixOS/nixpkgs/blob/6fca7073db4b529fb1db75cb03e8dc8c76b1a260/pkgs/top-level/linux-kernels.nix#L275-L277
https://github.com/NixOS/nixpkgs/blob/6fca7073db4b529fb1db75cb03e8dc8c76b1a260/pkgs/os-specific/linux/kernel/build.nix#L121-L128
https://github.com/NixOS/nixpkgs/blob/6fca7073db4b529fb1db75cb03e8dc8c76b1a260/pkgs/os-specific/linux/kernel/common-flags.nix#L39
Searching [`kernelModuleMakeFlags configure`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+kernelModuleMakeFlags+configure&type=code) seems only zfs is passing them to `configure` which is introduced in #435553
This issue should reopen.
