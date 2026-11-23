From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visual-paradigm-ce: 18.1.20261101 -> 18.1.20261104
Date: Mon, 23 Nov 2026 02:01:53 +0000
Message-ID: <591938.patch.28b4e27e5e1d@nixpkgs.nixlore.dev>
In-Reply-To: <591938@nixpkgs.nixlore.dev>
References: <591938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591938/commits/28b4e27e5e1dec664aa3eb594391850ad6c23c57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visual-paradigm-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visual-paradigm-ce/package.nix b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
index 839db972b915..be751fd48a4f 100644
--- a/pkgs/by-name/vi/visual-paradigm-ce/package.nix
+++ b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "visual-paradigm-ce";
-  version = "18.1.20261101";
+  version = "18.1.20261104";
 
   src =
     let
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://eu10-dl.visual-paradigm.com/visual-paradigm/vpce${majorMinor}/${suffix}/Visual_Paradigm_CE_${
         builtins.replaceStrings [ "." ] [ "_" ] majorMinor
       }_${suffix}_Linux64_InstallFree.tar.gz";
-      hash = "sha256-FhF1CKtXyyhOE9cuAhM3pHrXjukpGfNJTZznJaPHcI8=";
+      hash = "sha256-hsX5mJF1O/oLtIAY0vNvBl2EsjIvIuceOG26Xd4VxGg=";
     };
 
   passthru.updateScript = writeScript "update-visual-paradigm-ce" ''
