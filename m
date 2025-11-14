From: "Gleb Smirnov" <glebsmirnov0708@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] textpieces: 4.2.0 -> 4.3.1
Date: Fri, 14 Nov 2025 23:31:47 +0000
Message-ID: <461759.patch.fee2daf5f3b1@nixpkgs.nixlore.dev>
In-Reply-To: <461759@nixpkgs.nixlore.dev>
References: <461759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461759/commits/fee2daf5f3b17934cc04d06c0372935fc8d29ccd
X-GitHub-Login: liferooter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textpieces/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/textpieces/package.nix b/pkgs/by-name/te/textpieces/package.nix
index 10593a11195e..29b3d744d26e 100644
--- a/pkgs/by-name/te/textpieces/package.nix
+++ b/pkgs/by-name/te/textpieces/package.nix
@@ -20,18 +20,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "textpieces";
-  version = "4.2.0";
+  version = "4.3.1";
 
   src = fetchFromGitLab {
     owner = "liferooter";
     repo = "textpieces";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-JFHDPzVRD3HZI9+TBCe92xTcuIPAF/iD8hIiYPgetLc=";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-BUhcPnvi6cuhaYYNZV9pvOLH/cIV3t7ncpG55fBjqwo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-SMNyPo0y8376wjuZVyu3jMjfPgddEMrqCPvUzsYa0xc=";
+    hash = "sha256-bJKhakxHBhhqvgrFwEgaSNDI7cDaYQ+2SW/gSZzRvK0=";
   };
 
   nativeBuildInputs = [
@@ -73,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       zendo
+      liferooter
     ];
     teams = [ lib.teams.gnome-circle ];
   };
