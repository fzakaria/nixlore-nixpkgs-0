From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghc
Date: Sun, 09 Nov 2025 11:32:41 +0000
Message-ID: <459797.c3508040765@nixpkgs.nixlore.dev>
In-Reply-To: <459797@nixpkgs.nixlore.dev>
References: <459797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459797#issuecomment-3508040765
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some variations of this issue have been plaguing GHC for a long time due to how its memory allocation system works. You can probably work around this by increasing `ulimit`. If this is still an issue with GHC 9.12 and the soon to be released GHC 9.14, it may worth reporting this again upstream: https://gitlab.haskell.org/ghc/ghc/-/issues
