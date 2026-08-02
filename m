From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc966: bootstrap natively on riscv64-linux
Date: Sun, 02 Aug 2026 09:56:18 +0000
Message-ID: <541587.c5157003038@nixpkgs.nixlore.dev>
In-Reply-To: <541587@nixpkgs.nixlore.dev>
References: <541587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541587#issuecomment-5157003038
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If GHCs < `ghc9103` aren't used for much / by many, then I also wouldn't mind bumping the debian bootstraps package to the current sid state (9.10.3-4).

No need to remove supported combinations, when we can keep the 9.6 debian bindist for now.
