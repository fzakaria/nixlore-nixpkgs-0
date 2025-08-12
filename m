From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcHEAD: 9.15.20250805 -> 9.15.20250811
Date: Tue, 12 Aug 2025 20:14:20 +0000
Message-ID: <433134.rc2271090572@nixpkgs.nixlore.dev>
In-Reply-To: <433134.rc2270691022@nixpkgs.nixlore.dev>
References: <433134@nixpkgs.nixlore.dev> <433134.rc2270691022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433134#discussion_r2271090572
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix

GHC 9.14 has been branched off already, so the current ghcHEAD we have will become GHC 9.16; Yes we will need to create the file for 9.14 when it gets released, but I'd rather make a new one when that happens.
