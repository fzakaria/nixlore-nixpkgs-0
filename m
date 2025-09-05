From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Fri, 05 Sep 2025 17:18:57 +0000
Message-ID: <440271.c3259194574@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3259194574
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Certainly not soon enough for your schedule, so that won't work out :)

FWIW, the only hard deadline from my POV is whenever the 25.11 freeze gets scheduled for. But it would be *convenient* to be able to base further work on top of the cleaned‐up LLVM, to avoid rebasing the drop PR repeatedly, to not have to worry about reverting PRs that add dependencies on LLVMs that the authors don’t realize are actually already dead, etc., so I have a strong preference for at least not waiting more than one more `staging` cycle for the drops, and preferably for getting them directly into `master` instead.
