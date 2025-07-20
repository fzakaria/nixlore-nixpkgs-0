From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Sun, 20 Jul 2025 12:06:04 +0000
Message-ID: <426629.c3094477817@nixpkgs.nixlore.dev>
In-Reply-To: <426629@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#issuecomment-3094477817
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now created various PRs to fix attributes on `aarch64-linux` as well. There are still 55 more of those left, but all of them are related to `pkgsi686Linux`. This is harder to fix and I hope that #410056 will help for that.

Once aarch64-linux is done, the linux kernel will need to be handled for darwin. Once we have that, there will be 36 attributes remaining to fix on darwin. That's doable.
