From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Fri, 17 Apr 2026 19:35:51 +0000
Message-ID: <506489.c4270759844@nixpkgs.nixlore.dev>
In-Reply-To: <506489@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#issuecomment-4270759844
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You regenerated hackage-packages.nix with an outdated version of cabal2nix-unstable (presumably on an older version of the branch), so all generation needs to be redone on all commits.

I've checked that my version of `cabal2nix-unstable` has been `2.21.3-unstable-2026-03-30`. If the way you were able to tell that my regeneration was outdated was through the `license` field, I reran generation and still got the same license text. Namely: 

```bash
./maintainers/scripts/haskell/update-cabal2nix-unstable.sh
./maintainers/scripts/haskell/regenerate-hackage-packages.sh && nix fmt
```

Otherwise I did not notice any changes made to the generations after rebasing.
