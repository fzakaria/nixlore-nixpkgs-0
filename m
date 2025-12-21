From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Sun, 21 Dec 2025 13:56:09 +0000
Message-ID: <471091.c3678816383@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-3678816383
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Forgive me if I'm wrong but I thought I made sure to keep the RT kernel in the same attribute set as the normal one, just like the hardened kernel.

We have another attribute-set with kernel modules we recurse into and another kernel attribute, that's what I'm talking about.
