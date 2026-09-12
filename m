From: "OmarDardery" <OmarDardery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Sat, 12 Sep 2026 13:54:42 +0000
Message-ID: <554125.c5646311894@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5646311894
X-GitHub-Login: OmarDardery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the Kernel v7.1 is also removed from the upstream, now I can't upgrade my system anymore as I get error from the Kernel and Nvidia driver
> > error: linux 7.1 was removed because it has reached its end of life upstream

Theres also the fix in this thread which pins nvidia open drivers version, works with me with wayland + niri and noctalia on kernel 7.2.x
