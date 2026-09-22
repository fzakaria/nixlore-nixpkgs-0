From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pangomm_1_4: 2.46.4 -> 2.46.5
Date: Tue, 22 Sep 2026 06:10:13 +0000
Message-ID: <565735.patch.1779080b79a1@nixpkgs.nixlore.dev>
In-Reply-To: <565735@nixpkgs.nixlore.dev>
References: <565735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565735/commits/1779080b79a14ab891261c62cbc76ac547e4d15f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pangomm_2_48/1.4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pangomm_2_48/1.4.nix b/pkgs/by-name/pa/pangomm_2_48/1.4.nix
index 650e26b4a1cb..8a672f7f440d 100644
--- a/pkgs/by-name/pa/pangomm_2_48/1.4.nix
+++ b/pkgs/by-name/pa/pangomm_2_48/1.4.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation rec {
   pname = "pangomm";
-  version = "2.46.4";
+  version = "2.46.5";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor version}/pangomm-${version}.tar.xz";
-    sha256 = "sha256-uSAWZhUmQk3kuTd/FRL1l4H0H7FsnAJn1hM7oc1o2yI=";
+    sha256 = "sha256-OMoLBQsGXeTj2gwYLfZXQ3dXBju/DEtslWfdugGbHWg=";
   };
 
   outputs = [
