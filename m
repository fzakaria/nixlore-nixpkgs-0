From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Sat, 19 Sep 2026 15:07:05 +0000
Message-ID: <524417.c5742918212@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-5742918212
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should mark things as broken if the wrapping package is passage and the extension doesn't work? 

I was planning on starting to add patches for them to support passage. In the meantime marking them as broken is preferable to silent failure.

>That seems to e.g. be the case for pass-genphrase.

This is one I actually already have a [pr for](https://github.com/congma/pass-genphrase/pull/6), however I deem it unlikely that the author merges it anytime soon, since they haven't been active on github for years. I thought about adding that here, but I already have little hope that this gets merged anytime soon either, so I abstained from any further changes.
