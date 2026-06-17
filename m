From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] rhine: 0.3.0 -> 0.4.1
Date: Wed, 17 Jun 2026 00:46:43 +0000
Message-ID: <532513.patch.68c3090cd0a8@nixpkgs.nixlore.dev>
In-Reply-To: <532513@nixpkgs.nixlore.dev>
References: <532513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532513/commits/68c3090cd0a8094b8e1bd0cf410e76236f54cbcb
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhine/build.zig.zon.nix | 9 ++++-----
 pkgs/by-name/rh/rhine/package.nix       | 4 ++--
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/rh/rhine/build.zig.zon.nix b/pkgs/by-name/rh/rhine/build.zig.zon.nix
index 1b1bdeda748c..bbbe7e78e0bb 100644
--- a/pkgs/by-name/rh/rhine/build.zig.zon.nix
+++ b/pkgs/by-name/rh/rhine/build.zig.zon.nix
@@ -11,11 +11,10 @@ linkFarm "zig-packages" [
     };
   }
   {
-    name = "tributary-0.4.0-tqCfW5fFAAC_PBxqMMwGJRlbwU8XThn9b2zIieRvQgDX";
-    path = fetchgit {
-      url = "https://codeberg.org/Sivecano/libtributary";
-      rev = "ad5ee12ecae34c6aac55c55eeffce50f85cb3856";
-      hash = "sha256-PKtVtnUbfjOkAkYOaUCaMgAT/2rplMxFESgKNL9DFJk=";
+    name = "tributary-0.4.1-tqCfWzbUAACWcbClrEM-xQIfPNogwri6nGNyWrt123vK";
+    path = fetchzip {
+      url = "https://codeberg.org/Sivecano/libtributary/archive/0.5.0.tar.gz";
+      hash = "sha256-nyJLxQdiQ54gEf31M8tnE8ZGBYbl8tN9GzXsfRrHWIE=";
     };
   }
   {
diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
index bf546829a72b..3af9cece75f1 100644
--- a/pkgs/by-name/rh/rhine/package.nix
+++ b/pkgs/by-name/rh/rhine/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rhine";
-  version = "0.3.0";
+  version = "0.4.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "sivecano";
     repo = "rhine";
     tag = finalAttrs.version;
-    hash = "sha256-1urSOudD12Ge/hy3mGFfGNQAKLjqvuyV+cO1T4HloYs=";
+    hash = "sha256-wJPwooj1f1xb+DhnxaF6iDD9NASlgQZ1OPgrtCCXtoQ=";
   };
 
   nativeBuildInputs = [
