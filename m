From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isolate: 2.5 -> 2.7
Date: Fri, 25 Sep 2026 07:20:20 +0000
Message-ID: <566739.patch.97e43af39e44@nixpkgs.nixlore.dev>
In-Reply-To: <566739@nixpkgs.nixlore.dev>
References: <566739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566739/commits/97e43af39e44c41dedc25ecbf662bc18dafc1519
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isolate/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/is/isolate/package.nix b/pkgs/by-name/is/isolate/package.nix
index f06812ddb73d..80782045159c 100644
--- a/pkgs/by-name/is/isolate/package.nix
+++ b/pkgs/by-name/is/isolate/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "isolate";
-  version = "2.5";
+  version = "2.7";
 
   src = fetchFromGitHub {
     owner = "ioi";
     repo = "isolate";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-a6FQxyClE9cXB0wHV0Z4kjYY6S1+mUE4ReroOifNjKg=";
+    hash = "sha256-ySs9AEsOzuoJxTv+bbcy7lYCuVU1lUN5aXYC2aZFhss=";
   };
 
   nativeBuildInputs = [
@@ -58,6 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "isolate";
     homepage = "https://github.com/ioi/isolate";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ virchau13 ];
+    maintainers = with lib.maintainers; [
+      virchau13
+      hey2022
+    ];
   };
 })
