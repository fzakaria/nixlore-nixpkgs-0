From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Mon, 02 Feb 2026 21:58:38 +0000
Message-ID: <471091.c3837567641@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-3837567641
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it changes the kernel in some pretty fundamental aspects and for now at least is imo the most apt reason to have a separate variant of a kernel build in a distro. Here is an overview https://www.kernel.org/doc/html/next/core-api/real-time/differences.html

As far as the i915 incompat is concerned, the PR seems to note this wrt to already obsolete Intel GVT tech. I seem to remember something about iGPU load potentially affecting jitter in RT but idk much about it.
