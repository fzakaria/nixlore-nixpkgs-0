From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc{948,967,984,9102,9103,9121,9122}: backport patches for LLVM support
Date: Wed, 08 Oct 2025 19:01:36 +0000
Message-ID: <440774.c3382837306@nixpkgs.nixlore.dev>
In-Reply-To: <440774@nixpkgs.nixlore.dev>
References: <440774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440774#issuecomment-3382837306
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed this as part of the other PRs, without giving this an explicit PR-number-mention. The basic idea is simple: Drop GHCs first, then do the LLVM patches, because *this requires far fewer GHC builds this way*.
