From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 00:47:26 +0000
Message-ID: <440794.c3263319670@nixpkgs.nixlore.dev>
In-Reply-To: <440794@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#issuecomment-3263319670
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

“GHC 9.4.8 does not have a binary” would be one of those issues, especially in light of https://github.com/NixOS/nixpkgs/pull/440410. I guess bootstrapping with a newer GHC than the one you’re building won’t work, so… they’d have to use 9.0.2 (if that works?) or else the source‐based 9.4.8?
