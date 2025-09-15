From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stack: requires Cabal < 3.12
Date: Mon, 15 Sep 2025 12:46:24 +0000
Message-ID: <443130.c3292004852@nixpkgs.nixlore.dev>
In-Reply-To: <443130@nixpkgs.nixlore.dev>
References: <443130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443130#issuecomment-3292004852
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like a valid option to me, considering the huge override. Any idea when they would release stack 3.8.0 with GHC 9.10 support?

Given that master currently requires Cabal >= 3.14, it looks like the next stack version will be compatibly with GHC 9.12 or 9.14. Upgrading Cabal is much easier because we don't have to add any constraints, so that will likely simplify things.

Haven't seen any concrete plans though.
