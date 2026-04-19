From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: 3.6.2 -. 3.8.1
Date: Sun, 19 Apr 2026 15:47:24 +0000
Message-ID: <490347.c4276251410@nixpkgs.nixlore.dev>
In-Reply-To: <490347@nixpkgs.nixlore.dev>
References: <490347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490347#issuecomment-4276251410
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've pushed cleaned-up changes to [`S0AndS0/nixpkgs:prettier-upgrade`](https://github.com/S0AndS0/nixpkgs/tree/prettier-upgrade), and I'd be totally okay if ya wanted to fetch and squash 'em into this PR with some sorta _"co-authored"_ note in the message

This is a tricky one. I had a look at the commits, and they look good, but I observed a couple of things:

- There's a TODO comment there which should probably be resolved first. Feel free to just delete those lines if you want the rest to be included as-is.
- I can't see a reference to prettier-oxc-wasm-parser. Is it picked up by something dynamically, or am I missing something? Does it actually need to be part of the update?

As for including the commits in this PR, I just realised that's probably a bad idea. Your change is more complex than mine, so reviewers are more likely to have comments on your code. And then we'd be playing a game of telephone to get things fixed in this PR. So I would suggest that you just take what you need from my simple PR and incorporate that into a new PR.
