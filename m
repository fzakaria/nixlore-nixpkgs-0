From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.check_interfaces: fix compiler error
Date: Sat, 29 Aug 2026 16:19:02 +0000
Message-ID: <543918.c5463498552@nixpkgs.nixlore.dev>
In-Reply-To: <543918@nixpkgs.nixlore.dev>
References: <543918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543918#issuecomment-5463498552
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how did this work before without openssl?

@pbsds My bad there. Overriding the `CFLAGS` in the `makeFlags` to disable the error overwrote the compiler flags and necessary include flags for the OpenSSL headers. I've removed the troublesome error directly from the Makefile instead so that doesn't happen.
