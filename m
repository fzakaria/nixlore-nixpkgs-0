From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Mon, 12 Jan 2026 20:52:55 +0000
Message-ID: <471091.c3740441866@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-3740441866
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why? I can understand not wanting patched kernels ([...]), but my understanding is that now that PREEMPT_RT is now fully upstreamed it's eligible for being included in nixpkgs since it's not a downstream kernel

Does anybody have a good suggestion on where to draw the line then? Should we really add kernel attributes for each combination of kconfigt settings that aren't enabled by default?
