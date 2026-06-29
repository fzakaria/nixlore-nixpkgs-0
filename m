From: "kulczwoj" <kulczwoj.git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixinsight: 1.9.4-20260522 -> 1.9.4-20260621
Date: Mon, 29 Jun 2026 13:46:56 +0000
Message-ID: <536663.patch.5b5b87c7d85e@nixpkgs.nixlore.dev>
In-Reply-To: <536663@nixpkgs.nixlore.dev>
References: <536663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536663/commits/5b5b87c7d85e95f494eb3706e7f6b46b130dd309
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixinsight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixinsight/default.nix b/pkgs/by-name/pi/pixinsight/default.nix
index c4a133d7e783..00a2676e7a46 100644
--- a/pkgs/by-name/pi/pixinsight/default.nix
+++ b/pkgs/by-name/pi/pixinsight/default.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixinsight";
-  version = "1.9.4-20260522";
+  version = "1.9.4-20260621";
 
   src = requireFile {
     name = "PI-linux-x64-${finalAttrs.version}-c.tar.xz";
     url = "http://pixinsight.com";
-    hash = "sha256-+mMVAleBO5zVAOLfbvi2xedF5aTxzZoZl3UY6HzWW7I=";
+    hash = "sha256-ITJq6q7rLBYe1+6jk2ZtpOSu5M5Z5bRzFPu06PPd7UI=";
   };
 
   nativeBuildInputs = [
