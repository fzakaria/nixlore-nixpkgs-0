From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ihaskell: re-enable ihaskell-diagrams
Date: Sat, 20 Sep 2025 23:52:23 +0000
Message-ID: <444803.patch.b69e3a8b9a20@nixpkgs.nixlore.dev>
In-Reply-To: <444803@nixpkgs.nixlore.dev>
References: <444803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444803/commits/b69e3a8b9a207d7a3ebbb3cbf77c4ee84ffd44ac
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/ihaskell/wrapper.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/haskell/ihaskell/wrapper.nix b/pkgs/development/tools/haskell/ihaskell/wrapper.nix
index 21984b6e8da4..d33fb0fa5bf7 100644
--- a/pkgs/development/tools/haskell/ihaskell/wrapper.nix
+++ b/pkgs/development/tools/haskell/ihaskell/wrapper.nix
@@ -14,9 +14,7 @@ let
     [
       self.ihaskell
       self.ihaskell-blaze
-      # Doesn't work with latest ihaskell versions missing an unrelated change
-      # https://github.com/IHaskell/IHaskell/issues/1378
-      # self.ihaskell-diagrams
+      self.ihaskell-diagrams
     ]
     ++ packages self
   );
