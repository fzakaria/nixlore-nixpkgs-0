From: "kulczwoj" <kulczwoj.git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixinsight: 1.9.4-20260621 -> 1.9.5-20260917
Date: Sat, 19 Sep 2026 01:08:34 +0000
Message-ID: <564758.patch.7532b2c2c86b@nixpkgs.nixlore.dev>
In-Reply-To: <564758@nixpkgs.nixlore.dev>
References: <564758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564758/commits/7532b2c2c86bfed0182c53225f6903f87f47f68e
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixinsight/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pixinsight/default.nix b/pkgs/by-name/pi/pixinsight/default.nix
index 00a2676e7a46..e996851a7904 100644
--- a/pkgs/by-name/pi/pixinsight/default.nix
+++ b/pkgs/by-name/pi/pixinsight/default.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixinsight";
-  version = "1.9.4-20260621";
+  version = "1.9.5-20260917";
 
   src = requireFile {
-    name = "PI-linux-x64-${finalAttrs.version}-c.tar.xz";
+    name = "PI-linux-x64-gpu-${finalAttrs.version}-c.tar.xz";
     url = "http://pixinsight.com";
-    hash = "sha256-ITJq6q7rLBYe1+6jk2ZtpOSu5M5Z5bRzFPu06PPd7UI=";
+    hash = "sha256-Aykg4++BKHTXJcHLr6/QwrZjKF6WmMxC1zw0x8DDrbQ=";
   };
 
   nativeBuildInputs = [
