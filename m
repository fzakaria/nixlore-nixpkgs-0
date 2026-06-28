From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkrev: 9.6.1 -> 9.6.2
Date: Sun, 28 Jun 2026 00:33:49 +0000
Message-ID: <536159.patch.d83b24f90823@nixpkgs.nixlore.dev>
In-Reply-To: <536159@nixpkgs.nixlore.dev>
References: <536159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536159/commits/d83b24f908236c235d86d57785500462ef7a558d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkrev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tk/tkrev/package.nix b/pkgs/by-name/tk/tkrev/package.nix
index 9e6dbf6b83c1..e3a1a6da5a96 100644
--- a/pkgs/by-name/tk/tkrev/package.nix
+++ b/pkgs/by-name/tk/tkrev/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tkrev";
-  version = "9.6.1";
+  version = "9.6.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/tkcvs/tkrev_${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-hWGxxL7ArWPi1uCeigJIccke5vYTLn2OWHR7t8TIrZc=";
+    sha256 = "sha256-EDtRauiNoJDps/UHVw4tkfQ8vO5xvZehwtVzf75Hxww=";
   };
 
   buildInputs = [
