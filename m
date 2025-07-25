From: "eilvelia" <hi@eilvelia.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryninja-free: 5.0.7648 -> 5.1.8005
Date: Fri, 25 Jul 2025 20:16:58 +0000
Message-ID: <428440.patch.330b2e104196@nixpkgs.nixlore.dev>
In-Reply-To: <428440@nixpkgs.nixlore.dev>
References: <428440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428440/commits/330b2e1041966624a60e736bfa09c64acf940e1d
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binaryninja-free/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/binaryninja-free/package.nix b/pkgs/by-name/bi/binaryninja-free/package.nix
index cc39783e4275..2dc8abf92679 100644
--- a/pkgs/by-name/bi/binaryninja-free/package.nix
+++ b/pkgs/by-name/bi/binaryninja-free/package.nix
@@ -20,11 +20,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "binaryninja-free";
-  version = "5.0.7648";
+  version = "5.1.8005";
 
   src = fetchurl {
-    url = "https://github.com/Vector35/binaryninja-api/releases/download/v${finalAttrs.version}-stable/binaryninja_free_linux.zip";
-    hash = "sha256-CBRoQaVQ3/wlRA2SE3EOgM9BiU+WlT2nGi3CkBTrT+g=";
+    url = "https://github.com/Vector35/binaryninja-api/releases/download/stable/${finalAttrs.version}/binaryninja_free_linux.zip";
+    hash = "sha256-vXR0TXcQwEoYz1qiGO3TYajUt+QR9wfV0es6yTZvYLs=";
   };
 
   icon = fetchurl {
