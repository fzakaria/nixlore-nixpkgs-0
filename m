From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Sat, 22 Aug 2026 21:21:20 +0000
Message-ID: <550580.r5001028649@nixpkgs.nixlore.dev>
In-Reply-To: <550580@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#pullrequestreview-5001028649
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it'd be smarter to
- only expose an attrSet of attrSets, where the outer keys are `name`s, and internal keys are `body` and `modifiers`, nothing else really
   - as it is right now, I'm concerned with the "maintenance burden of keeping the nix code in sync with upstream" cost vs the benefits gained of this templating
- make sure the body is always required

Other than that I only have stylistic thoughts I'm unsure warrant the threshold for what's okay to nitpick in a review, generally looks good!

I cannot comment on the merit on the purpose of the PR though, only the merits of the nix-code itself, sorry!
