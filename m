From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc966: bootstrap natively on riscv64-linux
Date: Sun, 02 Aug 2026 09:55:01 +0000
Message-ID: <541587.r4838008419@nixpkgs.nixlore.dev>
In-Reply-To: <541587@nixpkgs.nixlore.dev>
References: <541587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541587#pullrequestreview-4838008419
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is currently missing the condition branches for `ghc967` and `ghc984` to be buildable with the added riscv64 bootstrap compiler.

This is still missing.

> Now that we're targeting haskell-updates and GHC 9.12, this should not need any other changes than adding the source information to the Debian 9.6 file, correct?

It seems that is not the case, because this is about the GHC version in the debian bindist, which requires LLVM. So there is no benefit in targeting haskell-updates here - in fact it would only delay this PR reaching master by *a lot*. So I suggest to go back to master :)
