From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Mon, 21 Sep 2026 18:16:46 +0000
Message-ID: <554125.c5765334464@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5765334464
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the fix would be to update nvidia-open to 610.57.04 or higher on NixOS 26.05: https://github.com/NVIDIA/open-gpu-kernel-modules/pull/1227#issuecomment-5181065697
