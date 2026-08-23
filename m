From: "Aaron L. Zeng" <me@bcc32.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fasd: switch to actively maintained fork
Date: Sun, 23 Aug 2026 17:05:52 +0000
Message-ID: <555799.patch.ccdf2c0f9133@nixpkgs.nixlore.dev>
In-Reply-To: <555799@nixpkgs.nixlore.dev>
References: <555799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555799/commits/ccdf2c0f9133bdc8b2be906db8a24c5b61bab189
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fasd/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fa/fasd/package.nix b/pkgs/by-name/fa/fasd/package.nix
index e11cf4f11ea3..d4e7cf7e8da4 100644
--- a/pkgs/by-name/fa/fasd/package.nix
+++ b/pkgs/by-name/fa/fasd/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation {
   pname = "fasd";
-  version = "unstable-2016-08-11";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
-    owner = "clvv";
+    owner = "whjvenyl";
     repo = "fasd";
-    rev = "90b531a5daaa545c74c7d98974b54cbdb92659fc";
-    sha256 = "0i22qmhq3indpvwbxz7c472rdyp8grag55x7iyjz8gmyn8gxjc11";
+    rev = "d58aaf42213463e49a0d704ad598026947f7404e";
+    hash = "sha256-XLlS+EsjTCI5oTdHuIwiNEXiEgaO6lLgA25bm55sve0=";
   };
 
   installPhase = ''
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    homepage = "https://github.com/clvv/fasd";
+    homepage = "https://github.com/whjvenyl/fasd";
     description = "Quick command-line access to files and directories for POSIX shells";
     license = lib.licenses.mit;
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     '';
 
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ bcc32 ];
     mainProgram = "fasd";
   };
 }
