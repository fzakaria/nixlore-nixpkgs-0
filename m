From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc91{0,2}: provide LLVM compatible assembler
Date: Tue, 09 Sep 2025 13:49:52 +0000
Message-ID: <440761.c3270838794@nixpkgs.nixlore.dev>
In-Reply-To: <440761@nixpkgs.nixlore.dev>
References: <440761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440761#issuecomment-3270838794
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, actually, `with-packages-wrapper.nix` should probably not be doing `inherit (haskellPackages) llvmPackages` and I’m wondering how that didn’t break on my PR.

This feature is mostly for convenience downstream and appears not to be used in Nixpkgs at all. In light of this, I've added a test in #441471.
