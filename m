From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 18:13:11 +0000
Message-ID: <428076.c3114395742@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3114395742
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I asked myself that question a few days ago and came up with #427724. The data is a bit noisy with higher chunkSizes, but there clearly is no difference in performance for different nix or lix versions for the CI's Eval job. Now this might change in the future, when more work has been done towards [Nix evaluator performance](https://discourse.nixos.org/t/transforming-global-software-distribution-with-nixpkgs/64989), but it's not the case right now.

Turns out I ran Nix 2.29 7x - and it didn't make much difference. Surprise. With [real](https://github.com/NixOS/nixpkgs/pull/427724#issuecomment-3114392727) data, Nix 2.30 is significantly faster than all others.
