From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler: (make built) add libnuma paths to pkg db
Date: Fri, 18 Jul 2025 17:49:29 +0000
Message-ID: <426196.r3034349637@nixpkgs.nixlore.dev>
In-Reply-To: <426196@nixpkgs.nixlore.dev>
References: <426196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426196#pullrequestreview-3034349637
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/383165/commits/c85e1af631078241941b0731820ee7420f62ba13, I propose to use the same GHC for setup for some of those "native cross" cases like pkgsStatic.

Would this (also) solve this, at least partially for the in-tree cases? If yes, would we still need this fix?
