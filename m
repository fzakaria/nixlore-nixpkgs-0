From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Thu, 16 Apr 2026 20:28:21 +0000
Message-ID: <506489.r4124191567@nixpkgs.nixlore.dev>
In-Reply-To: <506489@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#pullrequestreview-4124191567
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've picked 2f5bdca277dc71ea910b2ac4112946411cf1323f onto haskell-updates manually.

You regenerated `hackage-packages.nix` with an outdated version of cabal2nix-unstable (presumably on an older version of the branch), so all generation needs to be redone on all commits.
