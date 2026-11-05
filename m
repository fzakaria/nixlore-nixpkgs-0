From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsoup_3: 3.8.0 -> 3.8.1
Date: Thu, 05 Nov 2026 20:57:28 +0000
Message-ID: <583785.patch.0a9b91ada8b1@nixpkgs.nixlore.dev>
In-Reply-To: <583785@nixpkgs.nixlore.dev>
References: <583785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583785/commits/0a9b91ada8b107bd48674fdea4670468f232b67f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 71207071a0ea821bf1569d4bbe031f397e215ae3)
---
 pkgs/development/libraries/libsoup/3.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
index 773270fee7e1..1d4e39362640 100644
--- a/pkgs/development/libraries/libsoup/3.x.nix
+++ b/pkgs/development/libraries/libsoup/3.x.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libsoup";
-  version = "3.8.0";
+  version = "3.8.1";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-u/CPo+A6iMMaPSeg2Hy0IulJDy0I4UkhEQPfbWOKIjg=";
+    hash = "sha256-UBPc75E29vhh5lKfyleK9QwfUqOSGQJ/ta/2UtE3GgQ=";
   };
 
   depsBuildBuild = [
