From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.25 -> LTS 24.26
Date: Fri, 09 Jan 2026 14:35:40 +0000
Message-ID: <475278.c3729165755@nixpkgs.nixlore.dev>
In-Reply-To: <475278@nixpkgs.nixlore.dev>
References: <475278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475278#issuecomment-3729165755
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remaining failures that are not regressions:

- https://github.com/NixOS/nixpkgs/issues/478368
- fudgets (I'm not sure if anyone is motivated to patch that?!)
- duckdb-haskell (should probably unvendor)
- minisat-solver (should probably unvendor)
- bindings-gpgme
- HsSyck
- HsAsa
- ViennaRNA-bindings
- gi-ostree, unrelated to gcc15 (fix: https://github.com/NixOS/nixpkgs/pull/478424)
