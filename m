From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Thu, 18 Sep 2025 18:11:43 +0000
Message-ID: <440410.c3308914376@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3308914376
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, we may not immediately notice that 9.6.7 can't bootstrap 9.10.4 when 9.6.3 can.

Should this really happen, and before we can figure out better bootstrap paths via GHC 9.8.4 or so, we can always go back and revert this commit.

Targeted staging now, let's do it!
