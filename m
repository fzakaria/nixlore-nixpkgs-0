From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visual-paradigm-ce: 18.1.20261104 -> 18.1.20261201
Date: Wed, 02 Dec 2026 20:15:36 +0000
Message-ID: <596788.patch.c57e1040a93a@nixpkgs.nixlore.dev>
In-Reply-To: <596788@nixpkgs.nixlore.dev>
References: <596788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596788/commits/c57e1040a93a92885236bd82ccad7e14e6b5b744
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visual-paradigm-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visual-paradigm-ce/package.nix b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
index be751fd48a4f..0c5f5b740273 100644
--- a/pkgs/by-name/vi/visual-paradigm-ce/package.nix
+++ b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "visual-paradigm-ce";
-  version = "18.1.20261104";
+  version = "18.1.20261201";
 
   src =
     let
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://eu10-dl.visual-paradigm.com/visual-paradigm/vpce${majorMinor}/${suffix}/Visual_Paradigm_CE_${
         builtins.replaceStrings [ "." ] [ "_" ] majorMinor
       }_${suffix}_Linux64_InstallFree.tar.gz";
-      hash = "sha256-hsX5mJF1O/oLtIAY0vNvBl2EsjIvIuceOG26Xd4VxGg=";
+      hash = "sha256-AbNqUCGDx8rF/umlZ1+G42pE6L0XyCj60KkBocxngCc=";
     };
 
   passthru.updateScript = writeScript "update-visual-paradigm-ce" ''
