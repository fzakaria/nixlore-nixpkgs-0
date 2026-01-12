From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Mon, 12 Jan 2026 21:12:16 +0000
Message-ID: <471091.c3740507529@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-3740507529
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anybody have a good suggestion on where to draw the line then?

I can't say I do have any good suggestions, but I also pretty strongly feel that "no kernel variations whatsoever" is not the correct line to draw, esp. since Chaotic nyx, seemingly the only place where a collection of such kernels _were_ provided, is now dead. I could maintain my own flake, and I guess if there's interest in such a thing I'm happy to be the change I want to see in the world, but I also feel that the nixpkgs kernel maintainer team is far more qualified to lead such an effort.
