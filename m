From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.haskell-language-server: fix or bump deps
Date: Tue, 23 Jun 2026 21:40:30 +0000
Message-ID: <525752.c4783695782@nixpkgs.nixlore.dev>
In-Reply-To: <525752@nixpkgs.nixlore.dev>
References: <525752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525752#issuecomment-4783695782
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to keep an older lsp around for `dhall-lsp-server`, it seems: https://hydra.nixos.org/build/332404916

lsp-client regressed, too, but that one doesn't seem to be important for anything.
