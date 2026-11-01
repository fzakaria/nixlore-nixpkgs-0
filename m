From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ios-webkit-debug-proxy: 1.9.2 -> 1.9.3
Date: Sun, 01 Nov 2026 18:12:26 +0000
Message-ID: <581866.patch.35797a2740ff@nixpkgs.nixlore.dev>
In-Reply-To: <581866@nixpkgs.nixlore.dev>
References: <581866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581866/commits/35797a2740ff0db338cfc42974a3ae582ec86735
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ios-webkit-debug-proxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/ios-webkit-debug-proxy/package.nix b/pkgs/by-name/io/ios-webkit-debug-proxy/package.nix
index 6cd96d0d9d74..52a0c93255df 100644
--- a/pkgs/by-name/io/ios-webkit-debug-proxy/package.nix
+++ b/pkgs/by-name/io/ios-webkit-debug-proxy/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ios-webkit-debug-proxy";
-  version = "1.9.2";
+  version = "1.9.3";
 
   outputs = [
     "out"
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google";
     repo = "ios-webkit-debug-proxy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-42hNAMokjfo7Vi1xclFcjUmioMFQW64HYTMvvTVk5hY=";
+    hash = "sha256-L3rD6BqdSSTNJiCxHTjgglQDZuqdQJv0GOvbPepHsC4=";
   };
 
   patches = [
