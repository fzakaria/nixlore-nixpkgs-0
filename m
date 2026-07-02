From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pangomm: 2.46.4 -> 2.46.5
Date: Thu, 02 Jul 2026 15:47:38 +0000
Message-ID: <537853.patch.6e54d4d8e59f@nixpkgs.nixlore.dev>
In-Reply-To: <537853@nixpkgs.nixlore.dev>
References: <537853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537853/commits/6e54d4d8e59f42c9f4ca6a6ca7cfe84f3d2f651f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pangomm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pangomm/default.nix b/pkgs/development/libraries/pangomm/default.nix
index 7e2c5f652a14..19f20fa09a42 100644
--- a/pkgs/development/libraries/pangomm/default.nix
+++ b/pkgs/development/libraries/pangomm/default.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pangomm";
-  version = "2.46.4";
+  version = "2.46.5";
 
   src = fetchurl {
     url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor version}/pangomm-${version}.tar.xz";
-    sha256 = "sha256-uSAWZhUmQk3kuTd/FRL1l4H0H7FsnAJn1hM7oc1o2yI=";
+    sha256 = "sha256-OMoLBQsGXeTj2gwYLfZXQ3dXBju/DEtslWfdugGbHWg=";
   };
 
   outputs = [
