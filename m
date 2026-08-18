From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Tue, 18 Aug 2026 23:35:56 +0000
Message-ID: <549823.c5335562932@nixpkgs.nixlore.dev>
In-Reply-To: <549823@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#issuecomment-5335562932
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from the previous PR, to have this on here as well:

> > This is currently missing the condition branches for `ghc967` and `ghc984` to be buildable with the added riscv64 bootstrap compiler.
> 
> This is still missing.

For keeping track of maintenance, since these require uncommon hardware to confirm functionality, could you also add yourself to `haskell.compiler.ghc966.meta.maintainers` (maybe with a comment next to the entries there to denote who's responsible for what platform) and [`/ci/OWNERS`](https://github.com/NixOS/nixpkgs/blob/d2dbdf997c7e0e3b16da918e83b9eaddaa468890/ci/OWNERS#L202) (for getting pings when this gets touched)?
