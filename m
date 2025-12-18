From: "winner!" <80017343+OV-ETN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labelife-label-printer: 2.2.0.002 -> 2.0.4
Date: Thu, 18 Dec 2025 05:34:58 +0000
Message-ID: <471889.patch.575cc8b3c37d@nixpkgs.nixlore.dev>
In-Reply-To: <471889@nixpkgs.nixlore.dev>
References: <471889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471889/commits/575cc8b3c37db45efe5759d2ae102fdc49432ab1
X-GitHub-Login: OV-ETN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labelife-label-printer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/labelife-label-printer/package.nix b/pkgs/by-name/la/labelife-label-printer/package.nix
index 6d4b1a8bc730..7e6ea1f9d486 100644
--- a/pkgs/by-name/la/labelife-label-printer/package.nix
+++ b/pkgs/by-name/la/labelife-label-printer/package.nix
@@ -18,7 +18,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "labelife-label-printer";
-  version = "2.2.0.002";
+  version = "2.0.4";
 
   arch =
     archAttrset.${stdenv.hostPlatform.system}
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://oss.qu-in.ltd/Labelife/Label_Printer_Driver_Linux.zip";
-    hash = "sha256-yUrEV3pdTqiATZ1V9Ze0zTjsyA3b9i+Bbh1v0FzGeas=";
+    hash = "sha256-qpsyOuTrOTcXEQeCNNRV0QeV0s0RD2eqy/tGTA7qMWA=";
   };
 
   nativeBuildInputs = [
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     unzip -q ${finalAttrs.src}
 
     # Extract inner tar.gz with --strip-components=1 to remove the `LabelPrinter-${finalAttrs.version}/` prefix
-    tar -xzf Label_Printer_Driver_Linux.tar.gz --strip-components=1
+    tar -xzf *.tar.gz --strip-components=1
 
     runHook postUnpack
   '';
