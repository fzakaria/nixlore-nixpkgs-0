From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vdrPlugins.fritzbox: 1.5.4 -> 1.5.8
Date: Tue, 31 Mar 2026 20:30:12 +0000
Message-ID: <505452.patch.5ffc7ea43c88@nixpkgs.nixlore.dev>
In-Reply-To: <505452@nixpkgs.nixlore.dev>
References: <505452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505452/commits/5ffc7ea43c886088bba1b33d7e6b27d84f982f39
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/plugins.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
index 944c8302b6fa..3b5cd138f729 100644
--- a/pkgs/applications/video/vdr/plugins.nix
+++ b/pkgs/applications/video/vdr/plugins.nix
@@ -4,7 +4,7 @@
   vdr,
   fetchFromGitHub,
   graphicsmagick,
-  boost186,
+  boost,
   libgcrypt,
   ncurses,
   callPackage,
@@ -132,19 +132,19 @@ in
 
   fritzbox = stdenv.mkDerivation rec {
     pname = "vdr-fritzbox";
-    version = "1.5.4";
+    version = "1.5.8";
 
     src = fetchFromGitHub {
       owner = "jowi24";
       repo = "vdr-fritz";
       rev = version;
-      hash = "sha256-DGD73i+ZHFgtCo+pMj5JaMovvb5vS1x20hmc5t29//o=";
+      hash = "sha256-o+wJJCAOTg6pPScZ0iIiEWZyT2/++pLtuOppNeaXzmQ=";
       fetchSubmodules = true;
     };
 
     buildInputs = [
       vdr
-      boost186
+      boost
       libgcrypt
     ];
 
