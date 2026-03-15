From: "Dvd-Znf" <email@dvdznf.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] visual-paradigm-ce: 17.3.20260101 -> 18.0.20260303
Date: Sun, 15 Mar 2026 22:58:54 +0000
Message-ID: <500237.patch.2692ba53dd91@nixpkgs.nixlore.dev>
In-Reply-To: <500237@nixpkgs.nixlore.dev>
References: <500237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500237/commits/2692ba53dd91e0a2cd0527205ffa54299a150545
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visual-paradigm-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visual-paradigm-ce/package.nix b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
index 3d06bf435ded..c69d660051e0 100644
--- a/pkgs/by-name/vi/visual-paradigm-ce/package.nix
+++ b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "visual-paradigm-ce";
-  version = "17.3.20260101";
+  version = "18.0.20260303";
 
   src =
     let
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://eu10-dl.visual-paradigm.com/visual-paradigm/vpce${majorMinor}/${suffix}/Visual_Paradigm_CE_${
         builtins.replaceStrings [ "." ] [ "_" ] majorMinor
       }_${suffix}_Linux64_InstallFree.tar.gz";
-      hash = "sha256-RAujr6tws3HTyoZc6/MTbc5HEqyX9XmSl4IPJNayjQA=";
+      hash = "sha256-n6cijv9ndliqcvcbIOnMB/mwIjkOzWe1AcJZB+HdHBg=";
     };
 
   nativeBuildInputs = [
