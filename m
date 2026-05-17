From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: stackage LTS 24.38 -> Nightly 2026-05-16 / ghc: 9.10 -> 9.12
Date: Sun, 17 May 2026 12:21:08 +0000
Message-ID: <521235.c4470609405@nixpkgs.nixlore.dev>
In-Reply-To: <521235@nixpkgs.nixlore.dev>
References: <521235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521235#issuecomment-4470609405
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that could smooth our experience stabilizing this would be to use GHC 9.12.4 with a backported patch for <https://gitlab.haskell.org/ghc/ghc/-/issues/27121>. I briefly looked into this, unfortunately backports haven't happened yet and the commit marked as the fix for the issue depends on previous changes that also haven't been backported yet.
