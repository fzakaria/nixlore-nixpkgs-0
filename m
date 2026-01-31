From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Sat, 31 Jan 2026 14:30:03 +0000
Message-ID: <471091.c3828625622@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-3828625622
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this actually so common to use that we should do that?

I would appreciate having up-to-date PREEMPT_RT kernels.
Debian e.g. only provides up to three kernel variants per architecture. Their regular kernel config, RT variant and a smaller config cloud variant.
See https://salsa.debian.org/kernel-team/linux/-/tree/cb8f390b863644a8b327ebbffa4c69782935fba9/debian/config
