From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Sun, 11 Jan 2026 22:44:23 +0000
Message-ID: <471091.c3736173567@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-3736173567
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  In other words, I'd like to see the old linux_rt flavors go eventually (at the latest when the mainline variant becomes EOL) and no new kernel attributes.

Huh, where do you believe they should go then? I'd really like to be able to take advantage of a binary cache for linux kernel builds, as I run some pretty old hardware and am not eager to try to compile the kernel on a core 2 duo laptop with a 2 gigs of ram and a hard drive. So:

> I'd like to see [...] no new kernel attributes

Why? I can understand not wanting patched kernels (https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-3649217069), but my understanding is that now that `PREEMPT_RT` is now fully upstreamed it's eligible for being included in nixpkgs since it's not a downstream kernel. If it's an issue of maintenance burden I'd be happy to write some scripts to automate this! Thanks!
