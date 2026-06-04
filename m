From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 20:43:18 +0000
Message-ID: <511524.c4625946356@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4625946356
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nadja-y Also, apologies for being so annoying about compression trivialities! I was mostly thinking out loud, because I didn't have a clear winning strategy. Thanks for benchmarking, and feel free to tag me on a PR changing the compression if you want to revisit the decisions made here.

Haha, I hang up on the details as well and it is fun back and forth thinking out loud. Thanks for the review! I guess it is just how Lean 4 works inherently with .olean's as mmap targets. Luckily, we have the pre-processing now.
