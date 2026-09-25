From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] qcustomplot: fix homepage
Date: Fri, 25 Sep 2026 22:33:55 +0000
Message-ID: <566991.patch.d34b95bdd402@nixpkgs.nixlore.dev>
In-Reply-To: <566991@nixpkgs.nixlore.dev>
References: <566991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566991/commits/d34b95bdd402ed88a751a63dd8f543c5b0fa4f0d
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qcustomplot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qcustomplot/default.nix b/pkgs/development/libraries/qcustomplot/default.nix
index 89f490b70f6f..ed5294bc8186 100644
--- a/pkgs/development/libraries/qcustomplot/default.nix
+++ b/pkgs/development/libraries/qcustomplot/default.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "https://qtcustomplot.com/";
+    homepage = "https://www.qcustomplot.com/";
     description = "Qt C++ widget for plotting and data visualization";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
