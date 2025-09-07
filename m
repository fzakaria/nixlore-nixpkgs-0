From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{9102,9122}: drop
Date: Sun, 07 Sep 2025 09:56:42 +0000
Message-ID: <439323.c3263632113@nixpkgs.nixlore.dev>
In-Reply-To: <439323@nixpkgs.nixlore.dev>
References: <439323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439323#issuecomment-3263632113
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- 9.10.2 regression: https://gitlab.haskell.org/ghc/ghc/-/issues/25056
- 9.10.1 also still has text 2.1.1 which is not affected by https://github.com/haskell/text/issues/648

Didn't look for 9.12 yet which probably also has seen less exposure to real world usage.

In my experience, it takes some minor versions until GHC “settles down”, so to speak and this can take quite a while. 9.4 and 9.2 got up to .8 for a reason. It is also not uncommon for subsequent minor releases to introduce regressions unfortunately. 9.8 was pretty good in this regard, so let's hope 9.10 and 9.12 are similar.
