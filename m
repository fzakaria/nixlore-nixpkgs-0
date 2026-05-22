From: "Eli Saado" <eli5saado@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visual-paradigm-ce: 18.0.20260303 -> 18.0.20260511
Date: Fri, 22 May 2026 12:47:32 +0000
Message-ID: <523020.patch.d0eb512214da@nixpkgs.nixlore.dev>
In-Reply-To: <523020@nixpkgs.nixlore.dev>
References: <523020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523020/commits/d0eb512214da0b36bb89b999165069b0988ea38d
X-GitHub-Login: elisaado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visual-paradigm-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visual-paradigm-ce/package.nix b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
index 04e0d38884b6..8f3de47426c6 100644
--- a/pkgs/by-name/vi/visual-paradigm-ce/package.nix
+++ b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "visual-paradigm-ce";
-  version = "18.0.20260303";
+  version = "18.0.20260511";
 
   src =
     let
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://eu10-dl.visual-paradigm.com/visual-paradigm/vpce${majorMinor}/${suffix}/Visual_Paradigm_CE_${
         builtins.replaceStrings [ "." ] [ "_" ] majorMinor
       }_${suffix}_Linux64_InstallFree.tar.gz";
-      hash = "sha256-n6cijv9ndliqcvcbIOnMB/mwIjkOzWe1AcJZB+HdHBg=";
+      hash = "sha256-K3eJhS+hz0AlVB0a17Chf/PNa5bFXjVIaFHt9thlabo=";
     };
 
   passthru.updateScript = writeScript "update-visual-paradigm-ce" ''
