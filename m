From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] freenect: fix homepage
Date: Sat, 26 Sep 2026 10:26:25 +0000
Message-ID: <567139.patch.36f8deaa12ea@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/36f8deaa12ea4d27f7554471a33a173cc23e4173
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freenect/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freenect/package.nix b/pkgs/by-name/fr/freenect/package.nix
index 96de60571fe8..4f7d2fc8a9dc 100644
--- a/pkgs/by-name/fr/freenect/package.nix
+++ b/pkgs/by-name/fr/freenect/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Drivers and libraries for the Xbox Kinect device on Windows, Linux, and macOS";
-    homepage = "http://openkinect.org";
+    homepage = "https://github.com/OpenKinect/libfreenect";
     license = with lib.licenses; [
       gpl2
       asl20
