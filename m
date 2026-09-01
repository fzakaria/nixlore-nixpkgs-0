From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc914.Cabal_3_14_2_0: jailbreak
Date: Tue, 01 Sep 2026 10:23:32 +0000
Message-ID: <558615.c5492518134@nixpkgs.nixlore.dev>
In-Reply-To: <558615@nixpkgs.nixlore.dev>
References: <558615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558615#issuecomment-5492518134
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why fix 3.14.2.0 for 9.14?

My goal is to make `haskell.packages.ghc9141.haskell-language-server` build, which currently has multiple problems. One such problem is failing `Cabal-syntax_3_14_2_0`, which I think is relevant because of this overlay:
https://github.com/NixOS/nixpkgs/blob/776d33ff6005b97e7bdfeb76818e041c749c338c/pkgs/development/haskell-modules/configuration-common.nix#L199-L202
