From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.compiler.ghc* >= 9.8 link against `libzstd` for debug info compression
Date: Mon, 14 Jul 2025 11:09:41 +0000
Message-ID: <425059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425059
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[--enable-ipe-data-compression](https://downloads.haskell.org/~ghc/9.8.1/docs/users_guide/9.8.1-notes.html?highlight=enable-ipe-data-compression) is a new optional feature in GHC 9.8 which allows for compression of debug information. I wonder if this also includes profiling information which would be a big win.

cc @NixOS/haskell

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425059
