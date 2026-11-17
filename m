From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/problems: add problems.licenseless
Date: Tue, 17 Nov 2026 18:38:31 +0000
Message-ID: <588311.c6957380353@nixpkgs.nixlore.dev>
In-Reply-To: <588311@nixpkgs.nixlore.dev>
References: <588311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588311#issuecomment-6957380353
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@llakala would you mind clarifying what you mean with runs by default? Setting the default handler to warn or error?

Only setting that in CI should be rather easy to achieve, after all it all uses the existing meta.problems config infrastructure.

Without further concerted effort, I don't really see that happening any time soon since we still have thousands of licenseless packages.
Though I admit the idea here is to provide a mechanism that would allow us to forbid licenseless packages, which could be flipped in the future to increase pressure on the offending packages (and if in doubt, declare them unfree by default/drop them).

Ideally we should already roughly know how flipping that switch would look like, to make sure licenseless actually allows enforcing this without blowing up eval.
