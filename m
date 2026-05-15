From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages: enable LiquidHaskell stack on ghc910/912/914
Date: Fri, 15 May 2026 23:35:08 +0000
Message-ID: <520243.c4464521997@nixpkgs.nixlore.dev>
In-Reply-To: <520243@nixpkgs.nixlore.dev>
References: <520243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520243#issuecomment-4464521997
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The point is that every GHC version needs a specifically pinned version of Liquid Haskell,

This isn't most precise because doesn't account for the distinction between major and minor releases of GHC. The above applies to major releases. Across minor releases it's usually fine.
