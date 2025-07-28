From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] jacinda: drop obsolete override, now using happy == 2.1.6 by default
Date: Mon, 28 Jul 2025 23:02:17 +0000
Message-ID: <429212.patch.ba2424208e8d@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/ba2424208e8db12b83574ac86bc34f55b53be325
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b0a9884c8e98..b1fe928cd946 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -288,11 +288,6 @@ with haskellLib;
   # https://github.com/lspitzner/data-tree-print/issues/4
   data-tree-print = doJailbreak super.data-tree-print;
 
-  # jacinda needs latest version of alex and happy
-  jacinda = super.jacinda.override {
-    happy = self.happy_2_1_5;
-  };
-
   # Test suite hangs on 32bit. Unclear if this is a bug or not, but if so, then
   # it has been present in past versions as well.
   # https://github.com/haskell-unordered-containers/unordered-containers/issues/491
