From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins: update on 2026-01-10
Date: Sat, 10 Jan 2026 23:10:41 +0000
Message-ID: <478858.patch.2b964241d5f7@nixpkgs.nixlore.dev>
In-Reply-To: <478858@nixpkgs.nixlore.dev>
References: <478858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478858/commits/2b964241d5f7115ca0a97cdbc842e477ca1ee1a3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- compress: 0-unstable-2026-01-05 → 0-unstable-2026-01-10
- mediainfo: 25.5.31-unstable-2026-01-01 → 25.5.31-unstable-2026-01-07
- mime-ext: 25.12.29-unstable-2025-12-30 → 25.12.29-unstable-2026-01-07
- ouch: 0-unstable-2025-11-25 → 0-unstable-2026-01-09

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ya/yazi/plugins/compress/default.nix  | 6 +++---
 pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix | 6 +++---
 pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix  | 6 +++---
 pkgs/by-name/ya/yazi/plugins/ouch/default.nix      | 6 +++---
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/compress/default.nix b/pkgs/by-name/ya/yazi/plugins/compress/default.nix
index 299dfd5b741a..042efadbf6d8 100644
--- a/pkgs/by-name/ya/yazi/plugins/compress/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/compress/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "compress.yazi";
-  version = "0-unstable-2026-01-05";
+  version = "0-unstable-2026-01-10";
 
   src = fetchFromGitHub {
     owner = "KKV9";
     repo = "compress.yazi";
-    rev = "c9c16d8eb3d8f15bea5d58419229529921c58c94";
-    hash = "sha256-tllxA9rlyQGuFHMMhoTjjAAJImsCTAgawBd3c9ZGzMU=";
+    rev = "e6007f7c3f364cdb7146f5b6b282790948fb0bd6";
+    hash = "sha256-m5FfN2gnTHsbwP2aYaE+K6kNGfAC7HBVtCyy6HzNRrE=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
index ce895bd8b52b..6b85010096d4 100644
--- a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mediainfo.yazi";
-  version = "25.5.31-unstable-2026-01-01";
+  version = "25.5.31-unstable-2026-01-07";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "mediainfo.yazi";
-    rev = "90a165237447778109a281f5bfc8e7b73d371cd5";
-    hash = "sha256-PJyZ9Rs5WjHHfHPd9ROmWvos1YzBc83ppj4Y/obx4BE=";
+    rev = "7cd6b042aba45367701e00819705bd0bac2c963c";
+    hash = "sha256-Ehg8PFiOLy4iKgsOjj8KiNGTdj3VwkdmNP3lvdBi9aY=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix b/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix
index 980bc62c8cfb..c2d42627b270 100644
--- a/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mime-ext.yazi";
-  version = "25.12.29-unstable-2025-12-30";
+  version = "25.12.29-unstable-2026-01-07";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "da5b69563c67717c4bb422c9c72cc0cb9baa0632";
-    hash = "sha256-LjlcAKlAZ/r4BDdcUGFX+e4LLZRHEH/jCsciKMs4QWg=";
+    rev = "68f7d4898c19dcf50beda251f8143992c3e8371f";
+    hash = "sha256-6iA/C0dzbLPkEDbdEs8oAnVfG6W+L8/dYyjTuO5euOw=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/ouch/default.nix b/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
index 53e722f904ee..5004b81054ef 100644
--- a/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "ouch.yazi";
-  version = "0-unstable-2025-11-25";
+  version = "0-unstable-2026-01-09";
 
   src = fetchFromGitHub {
     owner = "ndtoan96";
     repo = "ouch.yazi";
-    rev = "cfb91404d3d83bcf7bbf90d689d226699b0e4147";
-    hash = "sha256-6TyKPsapXJMiSRFrKRfP/hamOiG6LfgbPp7flh5tKoo=";
+    rev = "594b8a2b246633d46b03a3261c9aebd1c4b5abf3";
+    hash = "sha256-+M0ZFh2jKts5GP9KgKsbpeNe0ldXQGyUZlYjDbp4yhw=";
   };
 
   meta = {
