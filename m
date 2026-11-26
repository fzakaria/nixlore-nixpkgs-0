From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foxglove-studio: 3.5.0 -> 3.6.1
Date: Thu, 26 Nov 2026 07:58:17 +0000
Message-ID: <593481.patch.0e2802c3862e@nixpkgs.nixlore.dev>
In-Reply-To: <593481@nixpkgs.nixlore.dev>
References: <593481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593481/commits/0e2802c3862e04f1457a97ceebf4fd6ef943dfef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxglove-studio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
index c471d85408a2..9b1c01208656 100644
--- a/pkgs/by-name/fo/foxglove-studio/package.nix
+++ b/pkgs/by-name/fo/foxglove-studio/package.nix
@@ -20,11 +20,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "foxglove-studio";
-  version = "3.5.0";
+  version = "3.6.1";
 
   src = fetchurl {
     url = "https://get.foxglove.dev/desktop/v${finalAttrs.version}/foxglove-studio-${finalAttrs.version}-linux-amd64.deb";
-    hash = "sha256-ya/S6WvzkXF0Pj3Puf7pc+K7XRaQLI35swTc2wGL/io=";
+    hash = "sha256-by+k9A35QKPReAQ1DVUeB1PcRIqWreS3bQhB71HU80U=";
   };
 
   nativeBuildInputs = [
