From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc966: bootstrap natively on riscv64-linux
Date: Fri, 24 Jul 2026 21:21:28 +0000
Message-ID: <541587.c5074535485@nixpkgs.nixlore.dev>
In-Reply-To: <541587@nixpkgs.nixlore.dev>
References: <541587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541587#issuecomment-5074535485
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I’m not at all opposed to switching to 9.6.6 if you want.

Now that we're targeting haskell-updates and GHC 9.12, this should not need any other changes than adding the source information to the Debian 9.6 file, correct?

Let's try that, fewer GHC variants to maintain is always better.
