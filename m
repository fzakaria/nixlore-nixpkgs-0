From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: various fixes around Cabal 3.18
Date: Sun, 30 Aug 2026 19:34:09 +0000
Message-ID: <553005.c5470809821@nixpkgs.nixlore.dev>
In-Reply-To: <553005@nixpkgs.nixlore.dev>
References: <553005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553005#issuecomment-5470809821
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why does this stupid PR stacking feature just not work -.-

This only works when all head branches are in the upstream repo/fork. I.e. the haskell-updates PR shows that it could be stacked (I think with staging-next or so), because they are both in `NixOS/...`.
