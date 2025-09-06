From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc91{0,2}: provide LLVM compatible assembler
Date: Sat, 06 Sep 2025 23:52:03 +0000
Message-ID: <440761.r3193988311@nixpkgs.nixlore.dev>
In-Reply-To: <440761@nixpkgs.nixlore.dev>
References: <440761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440761#pullrequestreview-3193988311
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks correct to me. Haven’t tested, but it can’t make anything worse for Hydra‐supported platforms and is already broken for LLVM‐using ones, so it seems harmless to land preemptively.

It‘d be nice to land this on `master`, as it will make it easier to test https://github.com/NixOS/nixpkgs/pull/440774 with these versions. (Unless we’re sending that one to `haskell-updates` too.)

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
