From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 20.0.0 -> 22.0.0, python3Packages.pyarrow: 20.0.0 -> 22.0.0
Date: Sun, 23 Nov 2025 19:01:10 +0000
Message-ID: <426611.c3568243334@nixpkgs.nixlore.dev>
In-Reply-To: <426611@nixpkgs.nixlore.dev>
References: <426611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426611#issuecomment-3568243334
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By this point I assumed that we'd be leaving this set of pull request after the branching point, i.e. just 26.04+, not 25.11. Because the risk of regressions vs. expected benefits. But it's not like I know the situation well around this set of packages.

It effectively locked out most Darwin fixes for this release cycle, see the graph at [zh.fail](https://zh.fail/). Darwin and Linux entered the cycle with roughly the same number of breakages.
