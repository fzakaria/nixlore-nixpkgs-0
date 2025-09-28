From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] ihaskell: re-enable ihaskell-diagrams
Date: Sun, 28 Sep 2025 23:19:32 +0000
Message-ID: <447025.patch.f865d6e14af5@nixpkgs.nixlore.dev>
In-Reply-To: <447025@nixpkgs.nixlore.dev>
References: <447025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447025/commits/f865d6e14af55f79108daaf9aa8aff6c7e2e6690
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d74914e95884b2628eacc1fed8042a9c604ef58d)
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
