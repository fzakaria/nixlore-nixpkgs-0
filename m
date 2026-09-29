From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwts: 26.07.00 -> 26.09.00
Date: Tue, 29 Sep 2026 18:25:18 +0000
Message-ID: <568342.patch.ae080cd75b14@nixpkgs.nixlore.dev>
In-Reply-To: <568342@nixpkgs.nixlore.dev>
References: <568342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568342/commits/ae080cd75b1469ce205d6b5585e553908945abed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/fwts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/fwts/default.nix b/pkgs/os-specific/linux/fwts/default.nix
index c1a893b72b24..f703268fed1a 100644
--- a/pkgs/os-specific/linux/fwts/default.nix
+++ b/pkgs/os-specific/linux/fwts/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwts";
-  version = "26.07.00";
+  version = "26.09.00";
 
   src = fetchFromGitHub {
     owner = "fwts";
     repo = "fwts";
     rev = "V${finalAttrs.version}";
-    hash = "sha256-82rk3yOvQCBfq833xiD82QParDJi8voszMGp47UR0qk=";
+    hash = "sha256-TD4MygsyS0GJcsl1+nrLaSKSqMGm8YfbT83INfUdGYM=";
   };
 
   nativeBuildInputs = [
