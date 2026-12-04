From: "backspace-phill" <mail@backspace-phill.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gram: 3.5.2 -> 3.7.0
Date: Fri, 04 Dec 2026 20:43:05 +0000
Message-ID: <597647.patch.7bbbc652e100@nixpkgs.nixlore.dev>
In-Reply-To: <597647@nixpkgs.nixlore.dev>
References: <597647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597647/commits/7bbbc652e100a711b521bbf138c4ddcaa6263444
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b5a898a80473047974e252f50d9c11407552f5c)
---
 pkgs/by-name/gr/gram/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
index 196dc47ab233..ea4dc4f4a690 100644
--- a/pkgs/by-name/gr/gram/package.nix
+++ b/pkgs/by-name/gr/gram/package.nix
@@ -30,7 +30,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gram";
-  version = "3.5.2";
+  version = "3.7.0";
 
   outputs = [
     "out"
@@ -46,10 +46,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "GramEditor";
     repo = "gram";
     tag = finalAttrs.version;
-    hash = "sha256-OGjHn8F0jdRwGadB/Rnza4uQEKBF4GOsfmUOCIc4xzM=";
+    hash = "sha256-nTVZjN/JJEaFHwIodyhagpl3HM+qyfM3V8jMaUvKcso=";
   };
 
-  cargoHash = "sha256-5894jBL/oDkcfnrRyM8s/NZlhWCtrSuAxvad1711uHk=";
+  cargoHash = "sha256-mOag/m1RqJGGdGgVpBYyg46A2ymLQrFsfIrwaBp84ik=";
 
   __structuredAttrs = true;
 
