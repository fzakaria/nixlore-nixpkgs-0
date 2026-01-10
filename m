From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Sat, 10 Jan 2026 16:23:44 +0000
Message-ID: <471091.c3733162995@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-3733162995
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whoops, forgot about this. I'm afraid I still don't exactly follow; what specifically is the change you would like me to make?

I don't think we should add new kernel attributes (i.e. `linux_rt_6_18`) just because we need a slightly different kernel config.
In other words, I'd like to see the old linux_rt flavors go eventually (at the latest when the mainline variant becomes EOL) and _no new kernel attributes_.
