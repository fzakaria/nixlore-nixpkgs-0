From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: sigsuspend autoconf probe fails in new darwin stdenv sandbox
Date: Sun, 26 Apr 2026 02:07:09 +0000
Message-ID: <513543.c4321051141@nixpkgs.nixlore.dev>
In-Reply-To: <513543@nixpkgs.nixlore.dev>
References: <513543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513543#issuecomment-4321051141
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did notice that a HUGE number of packages rebuilt on my machine yesterday, but I don't know for certain (yet) that it was caused by that merge.

It’s zero rebuilds, so there’s effectively no chance of this. You would have to have some kind of very arcane custom overlay setup designed to be sensitive to arbitrary changes to Nixpkgs internals that don’t otherwise change a single package hash.

Any change you’re seeing is far more likely to be caused by something that landed as part of https://github.com/NixOS/nixpkgs/pull/507470. Probably https://github.com/NixOS/nixpkgs/pull/504506. (Sorry, I only skimmed after the first obvious error since the rest looked like LLM output predicated on a false assumption.)
