From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.25 -> LTS 24.26
Date: Thu, 08 Jan 2026 12:07:31 +0000
Message-ID: <475278.c3723577598@nixpkgs.nixlore.dev>
In-Reply-To: <475278@nixpkgs.nixlore.dev>
References: <475278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475278#issuecomment-3723577598
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many gcc 18 regressions (regex-rure, nfc, heystone, …) are due to https://github.com/haskell/c2hs/issues/300.
