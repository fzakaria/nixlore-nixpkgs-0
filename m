From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 19:07:37 +0000
Message-ID: <440271.r3192387270@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#pullrequestreview-3192387270
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this huge amount of work! I could not find anything wrong with it.

- I could not find any LLVM related upstream commits that are missing here (i.e. excluding backend bug fixes and things we don't use like llvm-ar).
- I checked the backports and could not find any obvious mistakes.

I left some minor comments.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
