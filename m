From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rofi: 1.7.9.1 -> 2.0.0
Date: Thu, 04 Sep 2025 15:09:12 +0000
Message-ID: <440189.patch.c9f84d4570e4@nixpkgs.nixlore.dev>
In-Reply-To: <440189@nixpkgs.nixlore.dev>
References: <440189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440189/commits/c9f84d4570e4d493aed2da1249fb30cc79e4fbbd
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
index d581083e7ac1..6ed9b61a8c9d 100644
--- a/pkgs/applications/misc/rofi/default.nix
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -18,6 +18,9 @@
   pango,
   pkg-config,
   stdenv,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
   which,
   xcb-imdkit,
   xcbutil,
@@ -29,14 +32,14 @@
 
 stdenv.mkDerivation rec {
   pname = "rofi-unwrapped";
-  version = "1.7.9.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "davatorium";
     repo = "rofi";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-HZMVGlK6ig7kWf/exivoiTe9J/SLgjm7VwRm+KgKN44=";
+    hash = "sha256-akKwIYH9OoCh4ZE/bxKPCppxXsUhplvfRjSGsdthFk4=";
   };
 
   preConfigure = ''
@@ -67,6 +70,9 @@ stdenv.mkDerivation rec {
     libxcb
     libxkbcommon
     pango
+    wayland
+    wayland-protocols
+    wayland-scanner
     which
     xcb-imdkit
     xcbutil
