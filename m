From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Mon, 04 May 2026 08:12:22 +0000
Message-ID: <471091.c4369286150@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-4369286150
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't actually mind, personally, having a linux_latest-rt in Nixpkgs (but an -rt variant of every kernel would be excessive).  Other distros do it, there are strong needs for it, maintenance would be minimal, and it's not something we should enable by default.  Another case I'd be okay with would be attributes for non-default page size kernels, which is a very similar situation.

Naturally we'd have to come to an agreement among the kernel maintainers, though.
