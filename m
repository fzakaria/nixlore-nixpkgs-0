From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: re-add removed maintainer contact
Date: Sun, 21 Sep 2025 22:55:21 +0000
Message-ID: <445087.patch.16ab379967aa@nixpkgs.nixlore.dev>
In-Reply-To: <445087@nixpkgs.nixlore.dev>
References: <445087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445087/commits/16ab379967aaee779e86b98149259805e547f64d
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-lib-with-plugins/package.nix    | 5 +++++
 pkgs/by-name/mi/minetest-mapserver/package.nix       | 5 +++++
 pkgs/development/python-modules/pyldavis/default.nix | 5 +++++
 3 files changed, 15 insertions(+)

diff --git a/pkgs/by-name/al/alsa-lib-with-plugins/package.nix b/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
index d1d397132ba5..005706610377 100644
--- a/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
@@ -17,6 +17,11 @@ runCommand "${alsa-lib.pname}-${alsa-lib.version}"
   {
     meta = with lib; {
       description = "Wrapper to ease access to ALSA plugins";
+      longDescription = ''
+        Wrapper to ease access to ALSA plugins.
+
+        maintainer e-mail contact: Isidor Zeuner (gm6k) <nix@quidecco.pl>
+      '';
       mainProgram = "aserver";
       platforms = platforms.linux;
     };
diff --git a/pkgs/by-name/mi/minetest-mapserver/package.nix b/pkgs/by-name/mi/minetest-mapserver/package.nix
index 34a2576deb50..258d8a6c2569 100644
--- a/pkgs/by-name/mi/minetest-mapserver/package.nix
+++ b/pkgs/by-name/mi/minetest-mapserver/package.nix
@@ -19,6 +19,11 @@ buildGoModule rec {
 
   meta = {
     description = "Realtime mapserver for minetest";
+    longDescription = ''
+      Realtime mapserver for minetest.
+
+      maintainer e-mail contact: Isidor Zeuner (gm6k) <nix@quidecco.pl>
+    '';
     mainProgram = "mapserver";
     homepage = "https://github.com/minetest-mapserver/mapserver/blob/master/readme.md";
     changelog = "https://github.com/minetest-mapserver/mapserver/releases/tag/v${version}";
diff --git a/pkgs/development/python-modules/pyldavis/default.nix b/pkgs/development/python-modules/pyldavis/default.nix
index d9fe6d3c0dd8..23425ca861e6 100644
--- a/pkgs/development/python-modules/pyldavis/default.nix
+++ b/pkgs/development/python-modules/pyldavis/default.nix
@@ -43,6 +43,11 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/bmabey/pyLDAvis";
     description = "Python library for interactive topic model visualization";
+    longDescription = ''
+      Python library for interactive topic model visualization.
+
+      maintainer e-mail contact: Isidor Zeuner (gm6k) <nix@quidecco.pl>
+    '';
     license = licenses.bsd3;
     sourceProvenance = with sourceTypes; [ fromSource ];
     platforms = platforms.all;
