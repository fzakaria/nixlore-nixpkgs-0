From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river-classic: 0.3.17 -> 0.3.18
Date: Thu, 12 Nov 2026 18:06:19 +0000
Message-ID: <587292.patch.9c9d91c0b091@nixpkgs.nixlore.dev>
In-Reply-To: <587292@nixpkgs.nixlore.dev>
References: <587292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587292/commits/9c9d91c0b091b11a9418e1ae05b66749a8a39687
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/river/river-classic/releases/tag/v0.3.18
---
 .../ri/river-classic/build.zig.zon.nix        | 41 +++++++++++--------
 pkgs/by-name/ri/river-classic/package.nix     | 17 ++------
 2 files changed, 28 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ri/river-classic/build.zig.zon.nix b/pkgs/by-name/ri/river-classic/build.zig.zon.nix
index c5738b8cc3c5..754a22bfcc32 100644
--- a/pkgs/by-name/ri/river-classic/build.zig.zon.nix
+++ b/pkgs/by-name/ri/river-classic/build.zig.zon.nix
@@ -8,11 +8,11 @@
 
 linkFarm "zig-packages" [
   {
-    name = "aro-0.0.0-JSD1Qi7QNgDnfcrdEJf82v3o6MhZySjYVrtdfEf3E4Se";
+    name = "aro-0.0.0-JSD1QvCRNwC2O1Jkop9TO6sXb1U1vhrH8FnYK1VdEMKn";
     path = fetchgit {
-      url = "https://github.com/Vexu/arocc";
-      rev = "5f5a050569a95ecc40a426f0c3666ae7ef987ede";
-      hash = "sha256-f8Z0SXWx5Uia2TCMB5SUpcO8+xUnaWk32Oknva7xcxw=";
+      url = "https://codeberg.org/ziglang/arocc";
+      rev = "630d99ed60fe61ccabe721f1af60881f8b2adde3";
+      hash = "sha256-lG+T8svTkI3pHJrgTNccZS5sU2pMOMTs2gZ8qbTH5dQ=";
     };
   }
   {
@@ -23,32 +23,39 @@ linkFarm "zig-packages" [
     };
   }
   {
-    name = "translate_c-0.0.0-Q_BUWvP1BgCjAk6PWv5286tOlvzD9-X-NkuTzh0KxY0Q";
+    name = "pixman-0.4.0-LClMn_eWAAAa2zACATDpPwjuI5fWlO5cBp_F_M33hnNZ";
+    path = fetchzip {
+      url = "https://codeberg.org/ifreund/zig-pixman/archive/v0.4.0.tar.gz";
+      hash = "sha256-WK4wLkTHsjW3Qk17PV8M+xw2+0tjywS7BVqZhWAXt94=";
+    };
+  }
+  {
+    name = "translate_c-2.0.2-Q_BUWvBNBwDnyehSiuAJmdFcMYHYGA-Jc3KiYdrV2Dqx";
     path = fetchgit {
-      url = "https://codeberg.org/ziglang/translate-c/";
-      rev = "7a1a9fdc4ab00835748a6657ecbb835e3d5d45f7";
-      hash = "sha256-zdZ/it+/yNGfszHLqpXpi20Gkwm8fduMMs1/l9oaje8=";
+      url = "https://codeberg.org/ziglang/translate-c";
+      rev = "cfac21f3199b2b02ce3fd7db652aa456421fe4ab";
+      hash = "sha256-s3kHcl0SEgpTrPsjpzUsQS/6YDCfLCflj/HkIU59Kk0=";
     };
   }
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
-    name = "wlroots-0.20.1-jmOlcqNVBAB3uB5oqBTzpRlwu-FmMyyZMVAWCe5kmcSt";
+    name = "wlroots-0.20.3-jmOlcsh0BACce9rpfvzUI4V3AalGg9GE0QQkvRFoHo1c";
     path = fetchzip {
-      url = "https://codeberg.org/ifreund/zig-wlroots/archive/v0.20.1.tar.gz";
-      hash = "sha256-cfzHJ2ziiCkMyNlIo6I9o/NjaZGrsv22hq41WYwCnpk=";
+      url = "https://codeberg.org/ifreund/zig-wlroots/archive/v0.20.3.tar.gz";
+      hash = "sha256-v36Qvb9fbt+leGlve5HYQkEAq+eoIW+kQY/rX3E1keE=";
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
diff --git a/pkgs/by-name/ri/river-classic/package.nix b/pkgs/by-name/ri/river-classic/package.nix
index 4af3f5d5012e..20c4948cae51 100644
--- a/pkgs/by-name/ri/river-classic/package.nix
+++ b/pkgs/by-name/ri/river-classic/package.nix
@@ -1,7 +1,6 @@
 {
   callPackage,
   fetchFromCodeberg,
-  fetchpatch,
   lib,
   libGL,
   libevdev,
@@ -21,33 +20,25 @@
   wlroots_0_20,
   xwayland,
   xwaylandSupport ? true,
-  zig_0_16,
+  zig_0_17,
 }:
 let
   wlroots = wlroots_0_20;
-  zig = zig_0_16;
+  zig = zig_0_17;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "river-classic";
-  version = "0.3.17";
+  version = "0.3.18";
 
   outputs = [ "out" ] ++ lib.optionals withManpages [ "man" ];
 
   src = fetchFromCodeberg {
     owner = "river";
     repo = "river-classic";
-    hash = "sha256-+Geq3AetoiHB8xkMGf9nsYq8Mse2fZ5Edg1iOZ30f1A=";
+    hash = "sha256-KruHfjLQ2EXjzx2FwcVkDpIEMH+2YOTzpazu4u6iWkY=";
     tag = "v${finalAttrs.version}";
   };
 
-  # this fixes aarch64 build, remove on next update
-  patches = [
-    (fetchpatch {
-      url = "https://codeberg.org/river/river-classic/commit/b1af960e1bea8506c25179775c18f902a5cb8c87.diff";
-      hash = "sha256-7X7/ZNLLGlkxr6y3bw/INIRSCXrn3ach7V319nHLIQ8=";
-    })
-  ];
-
   deps = callPackage ./build.zig.zon.nix { };
 
   nativeBuildInputs = [
