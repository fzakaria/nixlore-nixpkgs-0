From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Tue, 09 Sep 2025 08:38:05 +0000
Message-ID: <440271.c3269543576@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3269543576
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect says that [1bda5b1](https://github.com/NixOS/nixpkgs/commit/1bda5b199d3bf976e9367ea3c51d854f6e8bcbde) `haskell.compiler.ghc{924,963,984}Binary: remove LLVM‐related dead code` caused eval failures in `master` for `ghc.bootPkgs.GlomeVec`:

#441101 seems to fix this.
