From: "Brandon Chinn" <brandonchinn178@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] hooky: 1.0.8 -> 1.0.9
Date: Sat, 21 Nov 2026 00:32:08 +0000
Message-ID: <591097.patch.2d2a554d07ac@nixpkgs.nixlore.dev>
In-Reply-To: <591097@nixpkgs.nixlore.dev>
References: <591097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591097/commits/2d2a554d07ac84da685f5365b4c8e4a278f65eca
X-GitHub-Login: brandonchinn178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hooky/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
index 0aeb118ab304..391942c9dd87 100644
--- a/pkgs/by-name/ho/hooky/package.nix
+++ b/pkgs/by-name/ho/hooky/package.nix
@@ -14,13 +14,13 @@ haskell.lib.compose.justStaticExecutables (
     { mkDerivation }:
     mkDerivation {
       pname = "hooky";
-      version = "1.0.8";
+      version = "1.0.9";
 
       src = fetchFromGitHub {
         owner = "brandonchinn178";
         repo = "hooky";
-        rev = "31a81c6a699912c5181ce3d38e7981d3e4f279ff";
-        hash = "sha256-je5yL8D6JXO7JvxnwyoWkSRqpcx3RynbT9BMx8sfYT8=";
+        rev = "5f44d5ed4ce4c7a7d58b28e3ca94c1d23a52a028";
+        hash = "sha256-DTTuYqrsp4M2Nut4zYhq9EMhgG7QG0WeO7wUAgpxTf4=";
       };
 
       isLibrary = true;
