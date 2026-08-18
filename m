From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: various fixes around Cabal 3.18
Date: Tue, 18 Aug 2026 12:20:13 +0000
Message-ID: <553005.c5328074079@nixpkgs.nixlore.dev>
In-Reply-To: <553005@nixpkgs.nixlore.dev>
References: <553005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553005#issuecomment-5328074079
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hpack doesn't support Cabal 3.18 yet, so cabal2nix-unstable can't be built with with Cabal >= 3.18 yet. (Having an hpack flag would probably be helpful…)
