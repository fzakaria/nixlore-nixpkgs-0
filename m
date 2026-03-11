From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins: update on 2026-03-10
Date: Wed, 11 Mar 2026 16:43:13 +0000
Message-ID: <498947.patch.082367556b37@nixpkgs.nixlore.dev>
In-Reply-To: <498947@nixpkgs.nixlore.dev>
References: <498947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498947/commits/082367556b372942018dfa0da645847aad911653
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- mediainfo: 25.5.31-unstable-2026-02-22 → 26.1.22-unstable-2026-03-08
  Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/20ecff6dd154da4c6e28fc7f754e865fd5f9d1b3...6fbed8d3b34e2f72a52a481ea1461db112ea835d
- ouch: 0-unstable-2026-01-09 → 0-unstable-2026-03-03
  Compare: https://github.com/ndtoan96/ouch.yazi/compare/594b8a2b246633d46b03a3261c9aebd1c4b5abf3...406ce6c13ec3a18d4872b8f64b62f4a530759b2c
- rsync: 0-unstable-2026-02-28 → 0-unstable-2026-03-07
  Compare: https://github.com/GianniBYoung/rsync.yazi/compare/c094a5ce2dc2ebdb37f97a6f1f15af6c14c06402...44f6979e5739c04039b1a8b0a04b2e2cb6cde46c

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix | 6 +++---
 pkgs/by-name/ya/yazi/plugins/ouch/default.nix      | 6 +++---
 pkgs/by-name/ya/yazi/plugins/rsync/default.nix     | 6 +++---
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
index 09c5d46e08ad..07eb1468aa0b 100644
--- a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mediainfo.yazi";
-  version = "25.5.31-unstable-2026-02-22";
+  version = "26.1.22-unstable-2026-03-08";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "mediainfo.yazi";
-    rev = "20ecff6dd154da4c6e28fc7f754e865fd5f9d1b3";
-    hash = "sha256-br8UDDPxVe4ZfoHIURD2zzjmyUImhKak0DYwCF9r2vw=";
+    rev = "6fbed8d3b34e2f72a52a481ea1461db112ea835d";
+    hash = "sha256-wmUseJ1li+J3euxtYtImIQ/NmbyAp8HhRZscC7Pib9s=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/ouch/default.nix b/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
index 5004b81054ef..e4b98366bba7 100644
--- a/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "ouch.yazi";
-  version = "0-unstable-2026-01-09";
+  version = "0-unstable-2026-03-03";
 
   src = fetchFromGitHub {
     owner = "ndtoan96";
     repo = "ouch.yazi";
-    rev = "594b8a2b246633d46b03a3261c9aebd1c4b5abf3";
-    hash = "sha256-+M0ZFh2jKts5GP9KgKsbpeNe0ldXQGyUZlYjDbp4yhw=";
+    rev = "406ce6c13ec3a18d4872b8f64b62f4a530759b2c";
+    hash = "sha256-14x/bD0aD9hXONaqQD8Dt7rLBCMq7bkVLH6uCPOQ0C8=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/rsync/default.nix b/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
index e590ae34f574..916119c8eb2a 100644
--- a/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
@@ -5,12 +5,12 @@
 }:
 mkYaziPlugin {
   pname = "rsync.yazi";
-  version = "0-unstable-2026-02-28";
+  version = "0-unstable-2026-03-07";
   src = fetchFromGitHub {
     owner = "GianniBYoung";
     repo = "rsync.yazi";
-    rev = "c094a5ce2dc2ebdb37f97a6f1f15af6c14c06402";
-    hash = "sha256-SqN3jDwHtsVDqawJyYHWdndi9IaCKPJH9+d7ffX9H7c=";
+    rev = "44f6979e5739c04039b1a8b0a04b2e2cb6cde46c";
+    hash = "sha256-54tXRwE1a+aq2cP4+ErXKQoHhUNx630sJZqiJpbrFT4=";
   };
 
   meta = {
