From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gi-crystal: 0.26.0 -> 0.26.1
Date: Fri, 11 Dec 2026 00:31:57 +0000
Message-ID: <600569.patch.93f11441eb5c@nixpkgs.nixlore.dev>
In-Reply-To: <600569@nixpkgs.nixlore.dev>
References: <600569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600569/commits/93f11441eb5c5c448f5a1818ee0cd99638669b72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gi-crystal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gi-crystal/package.nix b/pkgs/by-name/gi/gi-crystal/package.nix
index 501f2395e6cf..c4bde24720f6 100644
--- a/pkgs/by-name/gi/gi-crystal/package.nix
+++ b/pkgs/by-name/gi/gi-crystal/package.nix
@@ -7,13 +7,13 @@
 }:
 crystal.buildCrystalPackage rec {
   pname = "gi-crystal";
-  version = "0.26.0";
+  version = "0.26.1";
 
   src = fetchFromGitHub {
     owner = "hugopl";
     repo = "gi-crystal";
     rev = "v${version}";
-    hash = "sha256-/N4byXwWTKvqcXcABrvN2ei2ExQqgoMhbTZr7wHvw7E=";
+    hash = "sha256-QFddHin2xIwIOxEMnaKY92KVC/CqIhH00Ml89ay5gvc=";
   };
 
   patches = [
