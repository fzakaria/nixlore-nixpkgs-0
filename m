From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/4]_yaziPlugins.mime-ext:_0-unstable-2026-11-09_?= =?utf-8?q?=E2=86=92_0-unstable-2026-12-07?=
Date: Mon, 07 Dec 2026 17:56:49 +0000
Message-ID: <598852.patch.e2ce7cdb7e14@nixpkgs.nixlore.dev>
In-Reply-To: <598852@nixpkgs.nixlore.dev>
References: <598852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598852/commits/e2ce7cdb7e149b0ba7fa618f42f3891c33f04e34
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/70e03737ef91546e33114f94eabaad90d3b75c5f...bebf71320366393150774da8d497b34471599870
---
 pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix b/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix
index 149b9c82165a..680eaba0526a 100644
--- a/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mime-ext.yazi";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-12-07";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "70e03737ef91546e33114f94eabaad90d3b75c5f";
-    hash = "sha256-a4oddfENYnRD1AhDSBPBRMHgl+MPFnWELuO5uepOsqA=";
+    rev = "bebf71320366393150774da8d497b34471599870";
+    hash = "sha256-kbK+i5d97iKc3IavyLqWlTaO4ZiaVBZpmPBqgx0Q+Qk=";
   };
 
   meta = {
