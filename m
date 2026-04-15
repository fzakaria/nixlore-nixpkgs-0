From: "m-brl" <103381146+m-brl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visual-paradigm-ce: 18.0.20260303 -> 18.0.20260402
Date: Wed, 15 Apr 2026 18:54:03 +0000
Message-ID: <510386.patch.e2f54b5d159a@nixpkgs.nixlore.dev>
In-Reply-To: <510386@nixpkgs.nixlore.dev>
References: <510386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510386/commits/e2f54b5d159abee1e5c36dd474de7064bbc6f154
X-GitHub-Login: m-brl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: m-brl <103381146+m-brl@users.noreply.github.com>
---
 pkgs/by-name/vi/visual-paradigm-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visual-paradigm-ce/package.nix b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
index 04e0d38884b6..489d694c1970 100644
--- a/pkgs/by-name/vi/visual-paradigm-ce/package.nix
+++ b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "visual-paradigm-ce";
-  version = "18.0.20260303";
+  version = "18.0.20260402";
 
   src =
     let
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://eu10-dl.visual-paradigm.com/visual-paradigm/vpce${majorMinor}/${suffix}/Visual_Paradigm_CE_${
         builtins.replaceStrings [ "." ] [ "_" ] majorMinor
       }_${suffix}_Linux64_InstallFree.tar.gz";
-      hash = "sha256-n6cijv9ndliqcvcbIOnMB/mwIjkOzWe1AcJZB+HdHBg=";
+      hash = "sha256-PXudAIdT2lKYUEzpHb24VAHNm6kQYHihbsgfPi6OaW4=";
     };
 
   passthru.updateScript = writeScript "update-visual-paradigm-ce" ''
