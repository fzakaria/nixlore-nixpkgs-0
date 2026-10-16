From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numkong: 7.8.4 -> 7.8.5
Date: Fri, 16 Oct 2026 08:57:48 +0000
Message-ID: <574766.patch.a4326d4194e1@nixpkgs.nixlore.dev>
In-Reply-To: <574766@nixpkgs.nixlore.dev>
References: <574766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574766/commits/a4326d4194e159877b29a930c04aaca3373654d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numkong/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/numkong/package.nix b/pkgs/by-name/nu/numkong/package.nix
index 366b2258ec78..d33f0c51d818 100644
--- a/pkgs/by-name/nu/numkong/package.nix
+++ b/pkgs/by-name/nu/numkong/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "numkong";
-  version = "7.8.4";
+  version = "7.8.5";
 
   outputs = [
     "out"
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ashvardanian";
     repo = "NumKong";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OXQQ0kOtQcfaMuhUXfD7z+MTcW2gF4Mtrn5APQZ1c6c=";
+    hash = "sha256-5Yg+WVbVHxySaP7XGUwq1AVB61RBE0h3Xa0Rg0ZBiTY=";
   };
 
   nativeBuildInputs = [ cmake ];
