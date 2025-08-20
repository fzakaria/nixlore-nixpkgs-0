From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] expidus: mark broken
Date: Wed, 20 Aug 2025 22:45:36 +0000
Message-ID: <435426.patch.d2a2a2e079ac@nixpkgs.nixlore.dev>
In-Reply-To: <435426@nixpkgs.nixlore.dev>
References: <435426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435426/commits/d2a2a2e079ac5db7c4cbfc92174508a62373a936
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/expidus/calculator/default.nix   | 1 +
 pkgs/desktops/expidus/file-manager/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/desktops/expidus/calculator/default.nix b/pkgs/desktops/expidus/calculator/default.nix
index 528d77648b5f..87465c7b6d7a 100644
--- a/pkgs/desktops/expidus/calculator/default.nix
+++ b/pkgs/desktops/expidus/calculator/default.nix
@@ -44,6 +44,7 @@ flutter.buildFlutterApplication rec {
   '';
 
   meta = with lib; {
+    broken = true;
     description = "ExpidusOS Calculator";
     homepage = "https://expidusos.com";
     license = licenses.gpl3Only;
diff --git a/pkgs/desktops/expidus/file-manager/default.nix b/pkgs/desktops/expidus/file-manager/default.nix
index b32b84d10999..a9eb0c05f7b6 100644
--- a/pkgs/desktops/expidus/file-manager/default.nix
+++ b/pkgs/desktops/expidus/file-manager/default.nix
@@ -44,6 +44,7 @@ flutter.buildFlutterApplication rec {
   '';
 
   meta = with lib; {
+    broken = true;
     description = "ExpidusOS File Manager";
     homepage = "https://expidusos.com";
     license = licenses.gpl3;
