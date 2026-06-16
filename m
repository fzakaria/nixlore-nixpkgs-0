From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] stdenv/problems: only run problem if it's not ignored
Date: Tue, 16 Jun 2026 16:01:47 +0000
Message-ID: <519600.r4508166076@nixpkgs.nixlore.dev>
In-Reply-To: <519600@nixpkgs.nixlore.dev>
References: <519600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519600#pullrequestreview-4508166076
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit late with the review, but this is great! I tried to get the performance impact as low as possible in the PR that implemented `meta.problems` (https://github.com/NixOS/nixpkgs/pull/338267) compared to the original (https://github.com/NixOS/nixpkgs/pull/177272), but the optimisation here didn't occur to me, so thank you!

I checked out the code as well, no complaints to be found there :)
