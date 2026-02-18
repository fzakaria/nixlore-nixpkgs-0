From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.27 -> LTS 24.29
Date: Wed, 18 Feb 2026 08:36:23 +0000
Message-ID: <485516.c3919432412@nixpkgs.nixlore.dev>
In-Reply-To: <485516@nixpkgs.nixlore.dev>
References: <485516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485516#issuecomment-3919432412
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently don't have an open haskell-updates PR (it's my turn right now, and I plan to open one soon), so I'm posting here:

@mdaniels5757 I see you have been fixing the automatic merge for haskell-updates a few times in the last couple of days - thank you. However, I now noticed 3 times in a row, that after the merge the haskell-updates branch has broken treefmt or eval and I had to fix it manually.

Please make sure to run `treefmt` and `nix-build ci -A eval.baseline` locally before pushing to the haskell-updates branch after fixing conflicts - and fixing any errors in the merge commit itself.
