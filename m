From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] waylock: 1.6.0 -> 1.7.0
Date: Thu, 12 Nov 2026 17:57:15 +0000
Message-ID: <587285.patch.83b05d5e544e@nixpkgs.nixlore.dev>
In-Reply-To: <587285@nixpkgs.nixlore.dev>
References: <587285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587285/commits/83b05d5e544e69a9f2c9b45dcb087a5240b0837d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/ifreund/waylock/releases/tag/v1.7.0
---
 pkgs/by-name/wa/waylock/build.zig.zon.nix | 12 ++++++------
 pkgs/by-name/wa/waylock/package.nix       |  8 ++++----
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wa/waylock/build.zig.zon.nix b/pkgs/by-name/wa/waylock/build.zig.zon.nix
index 4ea8e40154ec..76979264501d 100644
--- a/pkgs/by-name/wa/waylock/build.zig.zon.nix
+++ b/pkgs/by-name/wa/waylock/build.zig.zon.nix
@@ -8,17 +8,17 @@
 
 linkFarm "zig-packages" [
   {
-    name = "wayland-0.6.0-lQa1kqz8AQADQmdNJsNhLoNHcnEGEUjrOaPV-dtEnEmX";
+    name = "wayland-0.7.0-lQa1kuP8AQD5dW7_o-VKLVD_QbqXe7Zob78r2su7Pyex";
     path = fetchzip {
-      url = "https://codeberg.org/ifreund/zig-wayland/archive/v0.6.0.tar.gz";
-      hash = "sha256-3m/ITNhZUJ/5uD/Tqm+0uZSktGoYgWF5oldOqOCUkIE=";
+      url = "https://codeberg.org/ifreund/zig-wayland/archive/v0.7.0.tar.gz";
+      hash = "sha256-9rsYFmaWySpCWuNLYuSmgrMFT+QXbdJAY2uEKW48+I8=";
     };
   }
   {
-    name = "xkbcommon-0.3.0-VDqIe3K9AQB2fG5ZeRcMC9i7kfrp5m2rWgLrmdNn9azr";
+    name = "xkbcommon-0.5.0-VDqIe8y3AgDU-cGL02xZplwABH3WbpTimrrgbgTgD_3g";
     path = fetchzip {
-      url = "https://codeberg.org/ifreund/zig-xkbcommon/archive/v0.3.0.tar.gz";
-      hash = "sha256-e5bPEfxl4SQf0cqccLt/py1KOW1+Q1+kWZUEXBbh9oQ=";
+      url = "https://codeberg.org/ifreund/zig-xkbcommon/archive/v0.5.0.tar.gz";
+      hash = "sha256-/q5qMF7fQboP4pWYurK/A7JSzl43Z6Cw1ReAGZQlt+c=";
     };
   }
 ]
diff --git a/pkgs/by-name/wa/waylock/package.nix b/pkgs/by-name/wa/waylock/package.nix
index 0f7f7ca4f6e9..62f9fb7ccb39 100644
--- a/pkgs/by-name/wa/waylock/package.nix
+++ b/pkgs/by-name/wa/waylock/package.nix
@@ -10,20 +10,20 @@
   wayland,
   wayland-scanner,
   wayland-protocols,
-  zig_0_16,
+  zig_0_17,
 }:
 let
-  zig = zig_0_16;
+  zig = zig_0_17;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "waylock";
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchFromCodeberg {
     owner = "ifreund";
     repo = "waylock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A/XPgoon1J+fmEVUGuqvqbimRRDfLPkzkMYipPaKrfo=";
+    hash = "sha256-0KSiAGsvdQdod5WviQe4gxKxV/fHx+IJ1oF6wZa2qA0=";
   };
 
   postPatch = ''
