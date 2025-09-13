From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] diagrams-builder: improve wording in initial comment
Date: Sat, 13 Sep 2025 22:50:06 +0000
Message-ID: <442761.patch.dc6a44124843@nixpkgs.nixlore.dev>
In-Reply-To: <442761@nixpkgs.nixlore.dev>
References: <442761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442761/commits/dc6a441248436e4bf82559bd8dd661720dda5b1c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/diagrams-builder/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/graphics/diagrams-builder/default.nix b/pkgs/tools/graphics/diagrams-builder/default.nix
index 290059b1c114..89d8bfbfde45 100644
--- a/pkgs/tools/graphics/diagrams-builder/default.nix
+++ b/pkgs/tools/graphics/diagrams-builder/default.nix
@@ -1,11 +1,11 @@
 /*
-  If user need access to more haskell package for building his
-  diagrams, he simply has to pass these package through the
-  extra packages function as follow in `config.nix`:
+  If a user needs access to more haskell packages for building their
+  diagrams, they simply have to pass these packages through the
+  extraPackages function, as follows:
 
   ~~~
   diagrams-builder.override {
-    extraPackages = self : [myHaskellPackage];
+    extraPackages = self: [ self.myHaskellPackage ];
   }
   ­~~~
 */
