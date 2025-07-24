From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 17:14:27 +0000
Message-ID: <428076.c3114237495@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3114237495
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can expect newer versions to generally have better performance, though, which is important for CI. (Though I know both Nix and Lix have had regressions on this front, but I believe the recent trend is upwards for both.)

I asked myself that question a few days ago and came up with #427724. The data is a bit noisy with higher chunkSizes, but there clearly is no difference in performance for different nix or lix versions for the CI's Eval job. Now this might change in the future, when more work has been done towards [Nix evaluator performance](https://discourse.nixos.org/t/transforming-global-software-distribution-with-nixpkgs/64989), but it's not the case right now.

> I feel like we should certainly test against default, right? Default is what we actually ship. Non‐default latest versions are less relevant by any metric.

We're not testing against the default version (2.28) right now either. I don't really think we need to, with the arguments in this thread, tbh.
