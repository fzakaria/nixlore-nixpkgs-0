From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluida-lv2: 0.9.5 -> 0.9.6
Date: Mon, 02 Nov 2026 16:50:57 +0000
Message-ID: <582309.patch.ffe2de1465f2@nixpkgs.nixlore.dev>
In-Reply-To: <582309@nixpkgs.nixlore.dev>
References: <582309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582309/commits/ffe2de1465f24f1d56522f63ab51cb124a391855
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluida-lv2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluida-lv2/package.nix b/pkgs/by-name/fl/fluida-lv2/package.nix
index c1ba67537dbc..5d6f14927f7f 100644
--- a/pkgs/by-name/fl/fluida-lv2/package.nix
+++ b/pkgs/by-name/fl/fluida-lv2/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluida-lv2";
-  version = "0.9.5";
+  version = "0.9.6";
 
   src = fetchFromGitHub {
     owner = "brummer10";
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # submodule: https://github.com/brummer10/libxputty.git
     fetchSubmodules = true;
-    hash = "sha256-5Oud5s81DIc7p/GAJT3i8FHHBh4y9uJqOxfchmX1nE4=";
+    hash = "sha256-n6eQGOTAXBRmSAXLdf9/zDWd8mq1z2D0w/784FQtO1A=";
   };
 
   nativeBuildInputs = [
