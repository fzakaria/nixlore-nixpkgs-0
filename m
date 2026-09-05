From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fvm: 4.3.0 -> 4.3.1
Date: Sat, 05 Sep 2026 11:15:12 +0000
Message-ID: <560168.patch.d1ec3f2cc808@nixpkgs.nixlore.dev>
In-Reply-To: <560168@nixpkgs.nixlore.dev>
References: <560168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560168/commits/d1ec3f2cc808a9202441aad3e17293a15f4cfe63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fv/fvm/package.nix       | 4 ++--
 pkgs/by-name/fv/fvm/pubspec.lock.json | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
index e449474cb249..28cf5b6ab2e0 100644
--- a/pkgs/by-name/fv/fvm/package.nix
+++ b/pkgs/by-name/fv/fvm/package.nix
@@ -10,13 +10,13 @@
 
 buildDartApplication (finalAttrs: {
   pname = "fvm";
-  version = "4.3.0";
+  version = "4.3.1";
 
   src = fetchFromGitHub {
     owner = "conceptadev";
     repo = "fvm";
     tag = finalAttrs.version;
-    hash = "sha256-SAWWKNbE/TyrP5bcIdDeAZa6/3d4D/Ru1PbcPvy9EDo=";
+    hash = "sha256-6NQbcPb8J/xUG289c/51Ck4Ms/ceXq50V0bbWq4iAeU=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/fv/fvm/pubspec.lock.json b/pkgs/by-name/fv/fvm/pubspec.lock.json
index c13695bea4b7..2192a90883db 100644
--- a/pkgs/by-name/fv/fvm/pubspec.lock.json
+++ b/pkgs/by-name/fv/fvm/pubspec.lock.json
@@ -684,11 +684,11 @@
       "dependency": "direct main",
       "description": {
         "name": "pub_updater",
-        "sha256": "54e8dc865349059ebe7f163d6acce7c89eb958b8047e6d6e80ce93b13d7c9e60",
+        "sha256": "739a0161d73a6974c0675b864fb0cf5147305f7b077b7f03a58fa7a9ab3e7e7d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.0"
+      "version": "0.5.0"
     },
     "pubspec_parse": {
       "dependency": "direct main",
