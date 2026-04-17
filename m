From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-petname: 2.0.2 -> 3.0.0
Date: Fri, 17 Apr 2026 06:11:02 +0000
Message-ID: <510763.r4126509569@nixpkgs.nixlore.dev>
In-Reply-To: <510763@nixpkgs.nixlore.dev>
References: <510763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510763#pullrequestreview-4126509569
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The only client-observable breaking change here is:

> One subtle change: if you use --seed, the generated names will differ from 2.x, since rand 0.10 produces different output for the same seed.


Given that the crate is relatively niche and the default behavior is implicitly seeded random, I don't see this as a blocker for merge.

Reviewed-by: JarvisCraft <JarvisCraft@users.noreply.github.com>
