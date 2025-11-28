From: "Dvd-Znf" <email@dvdznf.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visual-paradigm-ce: 17.3.20251162 -> 17.3.20251166
Date: Fri, 28 Nov 2025 22:28:23 +0000
Message-ID: <466082.patch.c4623d844be6@nixpkgs.nixlore.dev>
In-Reply-To: <466082@nixpkgs.nixlore.dev>
References: <466082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466082/commits/c4623d844be671e0e225989ae132ec46da3b4646
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visual-paradigm-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visual-paradigm-ce/package.nix b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
index 4028578e3a98..692e74cf9640 100644
--- a/pkgs/by-name/vi/visual-paradigm-ce/package.nix
+++ b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "visual-paradigm-ce";
-  version = "17.3.20251162";
+  version = "17.3.20251166";
 
   src =
     let
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://eu10-dl.visual-paradigm.com/visual-paradigm/vpce${majorMinor}/${suffix}/Visual_Paradigm_CE_${
         builtins.replaceStrings [ "." ] [ "_" ] majorMinor
       }_${suffix}_Linux64_InstallFree.tar.gz";
-      hash = "sha256-Af1aYb00OOsPP0vRqExr40GcvZQv5OZ2LJye8HOof1U=";
+      hash = "sha256-QCa5HsCA7L5ev1nySIpBRCkFvBabNsuBS4vA7zoyWvM=";
     };
 
   nativeBuildInputs = [
