From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cagebreak: 3.0.0 -> 3.1.0
Date: Thu, 06 Nov 2025 10:51:19 +0000
Message-ID: <459112.patch.3bdb8d8f9370@nixpkgs.nixlore.dev>
In-Reply-To: <459112@nixpkgs.nixlore.dev>
References: <459112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459112/commits/3bdb8d8f9370b76bf336e9ad3ed74bb4e0cae580
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cagebreak/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cagebreak/package.nix b/pkgs/by-name/ca/cagebreak/package.nix
index 49601ee280cf..5f4a1d2c5b01 100644
--- a/pkgs/by-name/ca/cagebreak/package.nix
+++ b/pkgs/by-name/ca/cagebreak/package.nix
@@ -23,18 +23,18 @@
   wayland-scanner,
   withXwayland ? true,
   xwayland,
-  wlroots_0_18,
+  wlroots_0_19,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cagebreak";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "project-repo";
     repo = "cagebreak";
     tag = finalAttrs.version;
-    hash = "sha256-vXRIZqFyywRettzriOArl1FGdzWdaeVOfYFZCiPLQZg=";
+    hash = "sha256-ADRtfzmn8DmDNbiJO3WbhQZiriJoUAG2TxPmx+RwPXE=";
   };
 
   nativeBuildInputs = [
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     systemd
     wayland
     wayland-protocols
-    wlroots_0_18
+    wlroots_0_19
   ];
 
   mesonFlags = [
