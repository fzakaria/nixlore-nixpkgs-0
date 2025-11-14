From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cross: Add 64-bit big-endian POWER
Date: Fri, 14 Nov 2025 18:37:41 +0000
Message-ID: <443234.c3534070916@nixpkgs.nixlore.dev>
In-Reply-To: <443234@nixpkgs.nixlore.dev>
References: <443234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443234#issuecomment-3534070916
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ppc64 ELFv2 cross GHC might need https://gitlab.haskell.org/ghc/ghc/-/commit/ead75532c9dc915bfa9ebaef0ef5d148e793cc0a, or smth similar / older but related to it, applied/backported to the various source-built GHC versions that we support. Will see if I can find the time to look into that.

Maybe interesting to @minijackson as well?
