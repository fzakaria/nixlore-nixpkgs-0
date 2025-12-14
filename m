From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.{ghc902Binary,ghc984Binary}: don't expose
Date: Sun, 14 Dec 2025 19:13:38 +0000
Message-ID: <469851.c3651844338@nixpkgs.nixlore.dev>
In-Reply-To: <469851@nixpkgs.nixlore.dev>
References: <469851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469851#issuecomment-3651844338
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inlining things in this way is not a good solution in general.

1. It makes downstream workarounds for certain things via overlays basically impossible or extremely brittle by forcing users to reimplement substantial parts of Nixpkgs in their overlay.
2. It also can encourage adding a lot of ad hoc logic to these let bindings instead of solving the same problem with cleaner and simpler expressions that are composable in useful ways via some package set fix point.
