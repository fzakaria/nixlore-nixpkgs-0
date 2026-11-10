From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] hyprpolkitagent: sort deps
Date: Tue, 10 Nov 2026 17:53:06 +0000
Message-ID: <586289.patch.70d3be13c196@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/70d3be13c196cf79ef8d1bad474bc101dd81aa10
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprpolkitagent/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/hy/hyprpolkitagent/package.nix b/pkgs/by-name/hy/hyprpolkitagent/package.nix
index 2af74464edbc..cffa7972355d 100644
--- a/pkgs/by-name/hy/hyprpolkitagent/package.nix
+++ b/pkgs/by-name/hy/hyprpolkitagent/package.nix
@@ -4,12 +4,12 @@
   cmake,
   pkg-config,
   fetchFromGitHub,
-  hyprtoolkit,
   hyprlang,
-  sdbus-cpp_2,
+  hyprtoolkit,
+  libxkbcommon,
   polkit,
+  sdbus-cpp_2,
   systemd,
-  libxkbcommon,
 }:
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprpolkitagent";
@@ -28,12 +28,12 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    hyprtoolkit
     hyprlang
-    sdbus-cpp_2
+    hyprtoolkit
+    libxkbcommon
     polkit
+    sdbus-cpp_2
     systemd
-    libxkbcommon
   ];
 
   meta = {
