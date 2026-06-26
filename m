From: "mpilgrem" <mpilgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates] stack: patch for semaphore-compat >= 2.0
Date: Fri, 26 Jun 2026 19:14:01 +0000
Message-ID: <534567.c4812680425@nixpkgs.nixlore.dev>
In-Reply-To: <534567@nixpkgs.nixlore.dev>
References: <534567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534567#issuecomment-4812680425
X-GitHub-Login: mpilgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of updates:
*   `semaphore-compat-2.0.0` has a bug on macOS. There is already a fix for that bug. See:
    * https://discourse.haskell.org/t/ghc-9-12-5-rc2-is-now-available/14313/10?u=mpilgrem ; and
*   I have a draft pull request in which Stack is built against GHC 9.12.5-rc2. See:
    * https://github.com/commercialhaskell/stack/pull/6935
