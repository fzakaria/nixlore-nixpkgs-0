From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] wayfire: add maintainer teatwig
Date: Sun, 09 Nov 2025 13:42:28 +0000
Message-ID: <460056.patch.d595d3b51ee3@nixpkgs.nixlore.dev>
In-Reply-To: <460056@nixpkgs.nixlore.dev>
References: <460056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460056/commits/d595d3b51ee33531514af8a3598980c1a1ede9d4
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/wayfire/default.nix   | 1 +
 pkgs/applications/window-managers/wayfire/wcm.nix       | 1 +
 pkgs/applications/window-managers/wayfire/wf-config.nix | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
index a62e955e0575..49acba82cc61 100644
--- a/pkgs/applications/window-managers/wayfire/default.nix
+++ b/pkgs/applications/window-managers/wayfire/default.nix
@@ -104,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "3D Wayland compositor";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      teatwig
       wucke13
       wineee
     ];
diff --git a/pkgs/applications/window-managers/wayfire/wcm.nix b/pkgs/applications/window-managers/wayfire/wcm.nix
index 9b633d3b6cbc..cc9902acc0dc 100644
--- a/pkgs/applications/window-managers/wayfire/wcm.nix
+++ b/pkgs/applications/window-managers/wayfire/wcm.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Wayfire Config Manager";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      teatwig
       wucke13
       wineee
     ];
diff --git a/pkgs/applications/window-managers/wayfire/wf-config.nix b/pkgs/applications/window-managers/wayfire/wf-config.nix
index fe53ca3065d9..544f577714c7 100644
--- a/pkgs/applications/window-managers/wayfire/wf-config.nix
+++ b/pkgs/applications/window-managers/wayfire/wf-config.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for managing configuration files, written for Wayfire";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      teatwig
       wucke13
       wineee
     ];
