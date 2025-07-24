From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloodhound: adjust repository
Date: Thu, 24 Jul 2025 17:24:43 +0000
Message-ID: <428113.patch.61d4790d3d4d@nixpkgs.nixlore.dev>
In-Reply-To: <428113@nixpkgs.nixlore.dev>
References: <428113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428113/commits/61d4790d3d4dcdfb670185a764660bee54185629
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloodhound/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index 63656e6bbf40..6b754ed4cf56 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "4.3.1";
 
   src = fetchzip {
-    url = "https://github.com/BloodHoundAD/BloodHound/releases/download/v${finalAttrs.version}/BloodHound-linux-x64.zip";
+    url = "https://github.com/SpecterOps/BloodHound-Legacy/releases/download/v${finalAttrs.version}/BloodHound-linux-x64.zip";
     hash = "sha256-gGfZ5Mj8rmz3dwKyOitRExkgOmSVDOqKpPxvGlE4izw=";
   };
 
@@ -119,10 +119,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Active Directory reconnaissance and attack path management tool";
-    homepage = "https://github.com/BloodHoundAD/BloodHound";
+    homepage = "https://github.com/SpecterOps/BloodHound-Legacy";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    changelog = "https://github.com/BloodHoundAD/BloodHound/releases/tag/v${finalAttrs.version}";
-    downloadPage = "https://github.com/BloodHoundAD/BloodHound/releases";
+    changelog = "https://github.com/SpecterOps/BloodHound-Legacy/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/SpecterOps/BloodHound-Legacy/releases";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ akechishiro ];
     platforms = [ "x86_64-linux" ];
