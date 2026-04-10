From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayqt: 0.3.0-unstable-2026-01-05 -> 0.3.0-unstable-2026-03-03
Date: Fri, 10 Apr 2026 01:50:40 +0000
Message-ID: <508494.patch.4a7bd75948b3@nixpkgs.nixlore.dev>
In-Reply-To: <508494@nixpkgs.nixlore.dev>
References: <508494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508494/commits/4a7bd75948b32c31d33229ce5c6ba22ba4ab4b21
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wayqt/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/wayqt/default.nix b/pkgs/development/libraries/wayqt/default.nix
index 215c1b3c558f..93069d20d41e 100644
--- a/pkgs/development/libraries/wayqt/default.nix
+++ b/pkgs/development/libraries/wayqt/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  replaceVars,
   meson,
   pkg-config,
   ninja,
@@ -13,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wayqt";
-  version = "0.3.0-unstable-2026-01-05";
+  version = "0.3.0-unstable-2026-03-03";
 
   src = fetchFromGitLab {
     owner = "desktop-frameworks";
     repo = "wayqt";
-    rev = "2750cd93a3110bff6345f9e2a1a3090a3e3f7203";
-    hash = "sha256-WGIZ3OgeGkQWEzc/m0/Moo9Qgr3vg4dFfQhba2vx0do=";
+    rev = "a7dfc9c682dce2721ddd84c17738619a95a23998";
+    hash = "sha256-rC4Gdhr8mkL2V3bMWprMRo75AIhk9OJsoWjlBUnILEA=";
   };
 
   nativeBuildInputs = [
