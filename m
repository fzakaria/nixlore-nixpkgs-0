From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable TCP_AO if not 32 bit
Date: Mon, 21 Sep 2026 07:21:06 +0000
Message-ID: <558908.c5756850081@nixpkgs.nixlore.dev>
In-Reply-To: <558908@nixpkgs.nixlore.dev>
References: <558908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558908#issuecomment-5756850081
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aleclearmind what does ratio mean?

Ops, I meant rationale.

> I have changed it to be more descriptive as I think you requested? Though I personally feel the commit message is now a tautology.

I looked up the docs of [TCP_AO](https://docs.kernel.org/networking/tcp_ao.html) and I found no reference to it not being supported on 32-bit systems, so it was not obvious to me.

Maybe instead of expanding the commit message I'd leave a comment to the relevant source above the change:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/net/ipv4/Kconfig#n750

It'd make it easy to check if it's still relevant in the future.
