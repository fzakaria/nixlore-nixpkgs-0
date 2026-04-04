From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhexen2: 1.5.9 -> 1.5.9-unstable-2026-03-15
Date: Sat, 04 Apr 2026 12:35:49 +0000
Message-ID: <506600.patch.d6e100525bd9@nixpkgs.nixlore.dev>
In-Reply-To: <506600@nixpkgs.nixlore.dev>
References: <506600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506600/commits/d6e100525bd9843a667a25f060f253a4263d6036
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/uh/uhexen2/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uh/uhexen2/package.nix b/pkgs/by-name/uh/uhexen2/package.nix
index 94532049a226..dbb3eeb74479 100644
--- a/pkgs/by-name/uh/uhexen2/package.nix
+++ b/pkgs/by-name/uh/uhexen2/package.nix
@@ -13,12 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "uhexen2";
-  version = "1.5.9";
+  # Switch to stable once it's tagged https://github.com/sezero/uhexen2/issues/76#issuecomment-3488634804
+  version = "1.5.9-unstable-2026-03-15";
 
   src = fetchgit {
     url = "https://git.code.sf.net/p/uhexen2/uhexen2";
-    sha256 = "0crdihbnb92awkikn15mzdpkj1x9s34xixf1r7fxxf762m60niks";
-    rev = "4ef664bc41e3998b0d2a55ff1166dadf34c936be";
+    rev = "adbdb95d941c7190984123cd4b7479720a294de6";
+    hash = "sha256-6bPBxaIkhDGC1eUAdamuoOlJU94TJou/ZvyFRFWP4A0=";
   };
 
   buildInputs = [
