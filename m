From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Tue, 29 Sep 2026 14:57:56 +0000
Message-ID: <554125.c5892811154@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5892811154
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would be very useful on e.g. the kernel itself as well. Just as a user of nixos.

The kernel itself is safe to change without restarting, because it doesn't change and userspace shouldnt depend on an exact version.

The nvidia driver has explicit checks that the `/run/opengl-driver/lib/libnvidia-graphics.so` matches the `/sys/module/nvidia/version`
