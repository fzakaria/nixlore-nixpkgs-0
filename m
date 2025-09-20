From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Sat, 20 Sep 2025 21:15:11 +0000
Message-ID: <429810.c3315264888@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3315264888
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things to look into fixing on staging(-next):

- [x] Downgrade hpack for stack https://github.com/NixOS/nixpkgs/pull/444773
- [ ] Fix krank https://github.com/guibou/krank/pull/101
- [ ] taffybar more or less blocked on https://github.com/taffybar/taffybar/issues/606
- [x] arbtt https://github.com/NixOS/nixpkgs/pull/444799
- [ ] termonad https://github.com/cdepillabout/termonad/issues/253 https://github.com/cdepillabout/termonad/issues/250
- [ ] lhs2tex
- [x] https://github.com/NixOS/nixpkgs/pull/444786
- [x] monad-bayes
- [x] binrep https://github.com/NixOS/nixpkgs/pull/444799
- [x] patat
- [x] spago https://github.com/NixOS/nixpkgs/pull/324944
