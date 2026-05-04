From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python2: remove from top level, isolate to resholve
Date: Mon, 04 May 2026 00:42:15 +0000
Message-ID: <516241.c4367597511@nixpkgs.nixlore.dev>
In-Reply-To: <516241@nixpkgs.nixlore.dev>
References: <516241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516241#issuecomment-4367597511
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> now `pypy = pypy3 = pypy311;`

I'm not sure that's a good idea. We also don't have `python = python3`.
We might even want to keep `pypy2` around. It's still supported by upstream. Though I doubt it's of much use given the lack of support for Python 2.7 in our Python package set.
