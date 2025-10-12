From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc963Binary: drop
Date: Sun, 12 Oct 2025 21:30:38 +0000
Message-ID: <444249.c3395380884@nixpkgs.nixlore.dev>
In-Reply-To: <444249@nixpkgs.nixlore.dev>
References: <444249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444249#issuecomment-3395380884
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is, this PR looks like it will rot in a deadlock situation because of the thread above, and I know how bad this can feel for a PR author with no strong opinion on the topic.

I personally tend to agree with emilazy that the native 32-bit bootstrap is not really worth keeping around.
But I also am not a regular contributor to the Haskell parts of nixpkgs (other than @sternenseemann, it seems), so I respect his opinion on this.

@sternenseemann can you confirm once more: If seen as a source of unwanted complexity, is  the pkgsi686Linux bootstrap around still important enough to you to warrant keeping it around?
