From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: fix build directory scrubbing
Date: Tue, 05 Aug 2025 03:39:14 +0000
Message-ID: <430769.c3153159409@nixpkgs.nixlore.dev>
In-Reply-To: <430769@nixpkgs.nixlore.dev>
References: <430769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430769#issuecomment-3153159409
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put this up before starting the bootstrap, but it does indeed work:
```
abs_srcdir=     /no-such-path/Python-3.13.5
abs_builddir=   /no-such-path/Python-3.13.5
```
It’s been broken for many years, I suppose. I got bored of tracing the blame back.
