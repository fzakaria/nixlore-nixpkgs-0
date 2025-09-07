From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc924Binary: drop
Date: Sun, 07 Sep 2025 17:48:55 +0000
Message-ID: <440976.c3263935930@nixpkgs.nixlore.dev>
In-Reply-To: <440976@nixpkgs.nixlore.dev>
References: <440976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440976#issuecomment-3263935930
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, though, we would either have to not move forward with https://github.com/NixOS/nixpkgs/pull/440410 and implement this change to make 9.6.3 bootstrap via 9.4.8, or have version divergence between using the cross‐compiled 9.4.8 bootstrap tarball vs. the 9.6.3 binary distribution.
