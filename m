From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc966: bootstrap natively on riscv64-linux
Date: Thu, 06 Aug 2026 09:36:00 +0000
Message-ID: <541587.c5202906232@nixpkgs.nixlore.dev>
In-Reply-To: <541587@nixpkgs.nixlore.dev>
References: <541587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541587#issuecomment-5202906232
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is currently missing the condition branches for `ghc967` and `ghc984` to be buildable with the added riscv64 bootstrap compiler.
> 
> This is still missing.
> 
> > Now that we're targeting haskell-updates and GHC 9.12, this should not need any other changes than adding the source information to the Debian 9.6 file, correct?
> 
> It seems that is not the case, because this is about the GHC version in the debian bindist, which requires LLVM. So there is no benefit in targeting haskell-updates here - in fact it would only delay this PR reaching master by _a lot_. So I suggest to go back to master :)

Hi,

Understood. I'm going to close the PR and recreate it against `master`, re-applying the fixes that are currently in `haskell-updates` but not in `master`.

Best Regards
