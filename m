From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Mon, 27 Apr 2026 09:16:34 +0000
Message-ID: <471091.c4325708696@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-4325708696
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And this is kinda the other problem: we're phasing out other variants right now because they're not really covered by the kernel team and so far nobody has stepped up consistently (point in case, hardened) which is the other reason we're not accepting new variants at the moment.

To be clear: if the existing realtime kernels are dropped specifically because of lack of maintainers, I will reluctantly accept becoming the maintainer for them, since it is something I am *actively* using (that being said, since I am not a committer and given my time situation no longer have plans to apply for it, I'll be entirely reliant on other committers to actually get the changes merged). I'll probably have to find some personal project to drop as a result, but that's the cost of using a community-supported distro. Right now, everything is working just fine on the realtime 6.6 kernel and it did have a very noticeable increase in stability compared to the non-RT variants.
