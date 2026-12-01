From: "backspace-phill" <mail@backspace-phill.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gram: 3.5.2 -> 3.7.0
Date: Tue, 01 Dec 2026 18:24:30 +0000
Message-ID: <596213.patch.9b5a898a8047@nixpkgs.nixlore.dev>
In-Reply-To: <596213@nixpkgs.nixlore.dev>
References: <596213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596213/commits/9b5a898a80473047974e252f50d9c11407552f5c
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
