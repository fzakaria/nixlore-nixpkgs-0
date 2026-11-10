From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visual-paradigm-ce: 18.1.20261012 -> 18.1.20261101
Date: Tue, 10 Nov 2026 18:57:08 +0000
Message-ID: <586326.patch.e4ea0e4409db@nixpkgs.nixlore.dev>
In-Reply-To: <586326@nixpkgs.nixlore.dev>
References: <586326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586326/commits/e4ea0e4409db00cff67830bb0fdd88128ab92c23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visual-paradigm-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visual-paradigm-ce/package.nix b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
index 1b9694045615..839db972b915 100644
--- a/pkgs/by-name/vi/visual-paradigm-ce/package.nix
+++ b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "visual-paradigm-ce";
-  version = "18.1.20261012";
+  version = "18.1.20261101";
 
   src =
     let
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://eu10-dl.visual-paradigm.com/visual-paradigm/vpce${majorMinor}/${suffix}/Visual_Paradigm_CE_${
         builtins.replaceStrings [ "." ] [ "_" ] majorMinor
       }_${suffix}_Linux64_InstallFree.tar.gz";
-      hash = "sha256-49/70FlQILdPkA3B4UBmAXHo9vxBqAhS6AaCNnbEVvc=";
+      hash = "sha256-FhF1CKtXyyhOE9cuAhM3pHrXjukpGfNJTZznJaPHcI8=";
     };
 
   passthru.updateScript = writeScript "update-visual-paradigm-ce" ''
