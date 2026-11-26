From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorscan: execute popcnt instruction on machine not supporting it.
Date: Thu, 26 Nov 2026 07:05:05 +0000
Message-ID: <590951.c7185078748@nixpkgs.nixlore.dev>
In-Reply-To: <590951@nixpkgs.nixlore.dev>
References: <590951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590951#issuecomment-7185078748
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream seems to say SSE4.2 is not supported. I may try to see if I could change some option and perform limited changes so it can compile the same way ARM does, but at that point hyperscan just work, so there I have nothing urging.

I'll close this issue. If I ever develop a fix, I'll do a PR (likely including an upstream PR)
