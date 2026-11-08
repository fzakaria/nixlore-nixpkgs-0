From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: fix Qt plugin path lookup
Date: Sun, 08 Nov 2026 08:48:39 +0000
Message-ID: <584621.c6719452367@nixpkgs.nixlore.dev>
In-Reply-To: <584621@nixpkgs.nixlore.dev>
References: <584621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584621#issuecomment-6719452367
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rachalaraj Whil it is true that Qt6 is already linked unconditionaly this adds even more on top. Comparing the brave closure before and after this change gives me +698.4 MiB (+90 paths). They come from additional Qt ayland and KDE packages. So a `plasmaSupport` option is not completeley unreasonable.

I don't say this is a blocker I just want to make sure maintainers are aware of the tradeoff between closure size and ease of use.
