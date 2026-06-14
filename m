From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Sun, 14 Jun 2026 13:14:16 +0000
Message-ID: <521260.c4701858186@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4701858186
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MangoIV In this case [ghc-lib with 9.6](https://hydra.nixos.org/build/331445298) which I think we'll need for building GHC with 9.6 (since upgrading further is probably not possible). I think the semaphore-compat downgrade will only be necessary for 9.4 and 9.6. 9.10 ships its own (older version) anyways. I think matching Stackage Nightly for those compiler version was ill advised.
