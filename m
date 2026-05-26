From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-typelits-natnormalise: fix tests
Date: Tue, 26 May 2026 16:46:31 +0000
Message-ID: <524100.c4546386689@nixpkgs.nixlore.dev>
In-Reply-To: <524100@nixpkgs.nixlore.dev>
References: <524100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524100#issuecomment-4546386689
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this problem will affect all GHC versions. Move the override to `configuration-nix.nix` (there is a similar one for ihaskell already, maybe nice to put there).
