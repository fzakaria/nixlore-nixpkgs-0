From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Tue, 20 Oct 2026 13:46:09 +0000
Message-ID: <521260.c6292347335@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-6292347335
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I am working on a fix for `cachix` which involves some surprisingly small patches, namely swapping out `memory` dependencies for `ram`. Since `ram` is a (mostly) API-compatible replacement, this is quite easy, and can be done on a shorter timescale than getting new releases for `hnix-store-core` etc. Is this acceptable? A similar patch already exists for `yesod`.
