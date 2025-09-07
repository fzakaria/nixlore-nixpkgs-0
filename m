From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 16:39:32 +0000
Message-ID: <440794.c3263895102@nixpkgs.nixlore.dev>
In-Reply-To: <440794@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#issuecomment-3263895102
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, my preference is to land this before #440774 (or #440273 if the unpins get moved there),

(Er, I meant https://github.com/NixOS/nixpkgs/pull/440271 here. But now there should be no textual conflict between the two, as the LLVM pinning changes will be moved to https://github.com/NixOS/nixpkgs/pull/440273. So I’d still like to see this land soon so I can rebase https://github.com/NixOS/nixpkgs/pull/440273, or else know that it won’t land soon. Of course, I’ll also rebase https://github.com/NixOS/nixpkgs/pull/440774 once the `master`‐targeting churn is merged and makes its way to `haskell-updates`.)
