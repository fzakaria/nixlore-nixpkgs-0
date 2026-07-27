From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.haskell-language-server: build with cabal-install 3.14
Date: Mon, 27 Jul 2026 20:44:25 +0000
Message-ID: <546105.c5096618646@nixpkgs.nixlore.dev>
In-Reply-To: <546105@nixpkgs.nixlore.dev>
References: <546105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546105#issuecomment-5096618646
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this fix is placed in configuration-common.nix, I'd like to see how it plays out with the other GHC versions as well. So we should probably look into these first.

`cabal-add 0.2.1` needs GHC 9.12. AFAICT both `0.2` on 9.10, and `0.2.1` on 9.14 currently have some `cabal-install-*` dep fail to build. Are we concerned that this fix makes the other versions harder to fix?
